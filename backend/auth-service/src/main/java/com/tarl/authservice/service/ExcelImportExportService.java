package com.tarl.authservice.service;

import com.tarl.authservice.entity.User;
import com.tarl.authservice.entity.Student;
import com.tarl.authservice.entity.Teacher;
import com.tarl.authservice.entity.Admin;
import com.tarl.authservice.repository.UserRepository;
import com.tarl.authservice.repository.StudentRepository;
import com.tarl.authservice.repository.TeacherRepository;
import com.tarl.authservice.repository.AdminRepository;
import org.apache.poi.ss.usermodel.*;
import org.apache.poi.xssf.usermodel.XSSFWorkbook;
import org.apache.commons.csv.CSVFormat;
import org.apache.commons.csv.CSVPrinter;
import org.apache.commons.csv.CSVParser;
import org.apache.commons.csv.CSVRecord;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.web.multipart.MultipartFile;

import java.io.ByteArrayOutputStream;
import java.io.InputStreamReader;
import java.io.StringWriter;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.time.format.DateTimeFormatter;
import java.util.ArrayList;
import java.util.List;

/**
 * Service pour l'import et l'export d'utilisateurs via Excel et CSV
 */
@Service
public class ExcelImportExportService {

    @Autowired
    private UserRepository userRepository;
    
    @Autowired
    private StudentRepository studentRepository;
    
    @Autowired
    private TeacherRepository teacherRepository;
    
    @Autowired
    private AdminRepository adminRepository;

    private static final DateTimeFormatter DATE_FORMATTER = DateTimeFormatter.ofPattern("yyyy-MM-dd");

    /**
     * Importer des utilisateurs depuis un fichier Excel
     */
    public List<User> importFromExcel(MultipartFile file) throws Exception {
        List<User> importedUsers = new ArrayList<>();
        
        try (Workbook workbook = new XSSFWorkbook(file.getInputStream())) {
            Sheet sheet = workbook.getSheetAt(0);
            
            // Lire chaque ligne (en sautant l'en-tête)
            for (int i = 1; i <= sheet.getLastRowNum(); i++) {
                Row row = sheet.getRow(i);
                if (row == null) continue;
                
                try {
                    User user = createUserFromExcelRow(row);
                    if (user != null) {
                        importedUsers.add(user);
                    }
                } catch (Exception e) {
                    // Logger l'erreur mais continuer l'import
                    System.err.println("Erreur ligne " + (i+1) + ": " + e.getMessage());
                }
            }
        }
        
        return importedUsers;
    }

    /**
     * Importer des utilisateurs depuis un fichier CSV
     */
    public List<User> importFromCSV(MultipartFile file) throws Exception {
        List<User> importedUsers = new ArrayList<>();
        
        try (CSVParser parser = new CSVParser(
                new InputStreamReader(file.getInputStream()),
                CSVFormat.DEFAULT.builder()
                    .setHeader()
                    .setSkipHeaderRecord(true)
                    .setIgnoreHeaderCase(true)
                    .setTrim(true)
                    .build())) {
            
            for (CSVRecord record : parser) {
                try {
                    User user = createUserFromCSVRecord(record);
                    if (user != null) {
                        importedUsers.add(user);
                    }
                } catch (Exception e) {
                    System.err.println("Erreur ligne " + parser.getCurrentLineNumber() + ": " + e.getMessage());
                }
            }
        }
        
        return importedUsers;
    }

    /**
     * Exporter des utilisateurs vers Excel
     */
    public byte[] exportToExcel(List<User> users) throws Exception {
        try (Workbook workbook = new XSSFWorkbook()) {
            Sheet sheet = workbook.createSheet("Utilisateurs");
            
            // Créer l'en-tête
            Row headerRow = sheet.createRow(0);
            String[] headers = {
                "ID", "Email", "Rôle", "Prénom", "Nom", "Classe", "École", 
                "Téléphone", "Date de naissance", "Statut", "Date création"
            };
            
            CellStyle headerStyle = createHeaderStyle(workbook);
            for (int i = 0; i < headers.length; i++) {
                Cell cell = headerRow.createCell(i);
                cell.setCellValue(headers[i]);
                cell.setCellStyle(headerStyle);
            }
            
            // Remplir les données
            int rowNum = 1;
            for (User user : users) {
                Row row = sheet.createRow(rowNum++);
                fillExcelRow(row, user);
            }
            
            // Auto-dimensionner les colonnes
            for (int i = 0; i < headers.length; i++) {
                sheet.autoSizeColumn(i);
            }
            
            // Convertir en bytes
            ByteArrayOutputStream outputStream = new ByteArrayOutputStream();
            workbook.write(outputStream);
            return outputStream.toByteArray();
        }
    }

    /**
     * Exporter des utilisateurs vers CSV
     */
    public byte[] exportToCSV(List<User> users) throws Exception {
        StringWriter writer = new StringWriter();
        
        try (CSVPrinter printer = new CSVPrinter(writer, CSVFormat.DEFAULT.builder()
                .setHeader("ID", "Email", "Rôle", "Prénom", "Nom", "Classe", "École", 
                           "Téléphone", "Date de naissance", "Statut", "Date création")
                .build())) {
            
            for (User user : users) {
                fillCSVRecord(printer, user);
            }
        }
        
        return writer.toString().getBytes();
    }

    /**
     * Créer un template Excel pour l'import
     */
    public byte[] createImportTemplate(String role) throws Exception {
        try (Workbook workbook = new XSSFWorkbook()) {
            Sheet sheet = workbook.createSheet("Template Import");
            
            // En-tête
            Row headerRow = sheet.createRow(0);
            CellStyle headerStyle = createHeaderStyle(workbook);
            
            String[] headers;
            if ("STUDENT".equalsIgnoreCase(role)) {
                headers = new String[]{
                    "Email", "Mot de passe", "Prénom", "Nom", "Classe (CE1-CE6)", 
                    "École", "Date de naissance (YYYY-MM-DD)", "Téléphone parent", "Email parent"
                };
            } else if ("TEACHER".equalsIgnoreCase(role)) {
                headers = new String[]{
                    "Email", "Mot de passe", "Prénom", "Nom", "Matière", 
                    "École", "Téléphone", "Années d'expérience"
                };
            } else {
                headers = new String[]{
                    "Email", "Mot de passe", "Prénom", "Nom", "Département", "Niveau d'accès"
                };
            }
            
            for (int i = 0; i < headers.length; i++) {
                Cell cell = headerRow.createCell(i);
                cell.setCellValue(headers[i]);
                cell.setCellStyle(headerStyle);
            }
            
            // Ligne d'exemple
            Row exampleRow = sheet.createRow(1);
            if ("STUDENT".equalsIgnoreCase(role)) {
                exampleRow.createCell(0).setCellValue("alami@tarl.ma");
                exampleRow.createCell(1).setCellValue("alami2025!");
                exampleRow.createCell(2).setCellValue("Ahmed");
                exampleRow.createCell(3).setCellValue("Alami");
                exampleRow.createCell(4).setCellValue("CE3");
                exampleRow.createCell(5).setCellValue("École Primaire Atlas");
                exampleRow.createCell(6).setCellValue("2015-03-15");
                exampleRow.createCell(7).setCellValue("+212600000000");
                exampleRow.createCell(8).setCellValue("parent.alami@email.com");
            }
            
            // Auto-dimensionner
            for (int i = 0; i < headers.length; i++) {
                sheet.autoSizeColumn(i);
            }
            
            ByteArrayOutputStream outputStream = new ByteArrayOutputStream();
            workbook.write(outputStream);
            return outputStream.toByteArray();
        }
    }

    // ========== Méthodes privées ==========

    private User createUserFromExcelRow(Row row) throws Exception {
        String email = getCellValueAsString(row.getCell(0));
        String password = getCellValueAsString(row.getCell(1));
        String role = getCellValueAsString(row.getCell(2));
        
        if (email == null || email.isEmpty() || password == null || password.isEmpty()) {
            return null;
        }
        
        // Créer l'utilisateur
        User user = new User();
        user.setEmail(email);
        user.setPassword(password); // Plain text selon la mémoire
        user.setRole(User.UserRole.valueOf(role.toUpperCase()));
        user.setIsActive(true);
        user.setCreatedAt(LocalDateTime.now());
        user.setUpdatedAt(LocalDateTime.now());
        
        // Sauvegarder l'utilisateur
        user = userRepository.save(user);
        
        // Créer le profil selon le rôle
        if (user.getRole() == User.UserRole.STUDENT) {
            createStudentProfile(user, row);
        } else if (user.getRole() == User.UserRole.TEACHER) {
            createTeacherProfile(user, row);
        } else if (user.getRole() == User.UserRole.ADMIN) {
            createAdminProfile(user, row);
        }
        
        return user;
    }

    private User createUserFromCSVRecord(CSVRecord record) throws Exception {
        String email = record.get("Email");
        String password = record.get("Mot de passe");
        String role = record.get("Rôle");
        
        if (email == null || email.isEmpty() || password == null || password.isEmpty()) {
            return null;
        }
        
        User user = new User();
        user.setEmail(email);
        user.setPassword(password);
        user.setRole(User.UserRole.valueOf(role.toUpperCase()));
        user.setIsActive(true);
        user.setCreatedAt(LocalDateTime.now());
        user.setUpdatedAt(LocalDateTime.now());
        
        user = userRepository.save(user);
        
        if (user.getRole() == User.UserRole.STUDENT) {
            createStudentProfileFromCSV(user, record);
        } else if (user.getRole() == User.UserRole.TEACHER) {
            createTeacherProfileFromCSV(user, record);
        } else if (user.getRole() == User.UserRole.ADMIN) {
            createAdminProfileFromCSV(user, record);
        }
        
        return user;
    }

    private void createStudentProfile(User user, Row row) {
        Student student = new Student();
        student.setUserId(user.getId());
        student.setFirstName(getCellValueAsString(row.getCell(3)));
        student.setLastName(getCellValueAsString(row.getCell(4)));
        
        String classLevel = getCellValueAsString(row.getCell(5));
        if (classLevel != null && !classLevel.isEmpty()) {
            try {
                student.setClassLevel(Student.ClassLevel.valueOf(classLevel));
            } catch (IllegalArgumentException e) {
                student.setClassLevel(Student.ClassLevel.CE1);
            }
        }
        
        student.setSchool(getCellValueAsString(row.getCell(6)));
        
        String dobString = getCellValueAsString(row.getCell(7));
        if (dobString != null && !dobString.isEmpty()) {
            try {
                student.setDateOfBirth(LocalDate.parse(dobString, DATE_FORMATTER));
            } catch (Exception e) {
                // Ignorer si la date est invalide
            }
        }
        
        student.setParentPhone(getCellValueAsString(row.getCell(8)));
        student.setParentEmail(getCellValueAsString(row.getCell(9)));
        student.setCreatedAt(LocalDateTime.now());
        student.setUpdatedAt(LocalDateTime.now());
        
        studentRepository.save(student);
    }

    private void createTeacherProfile(User user, Row row) {
        Teacher teacher = new Teacher();
        teacher.setUserId(user.getId());
        teacher.setFirstName(getCellValueAsString(row.getCell(3)));
        teacher.setLastName(getCellValueAsString(row.getCell(4)));
        teacher.setSubject(getCellValueAsString(row.getCell(5)));
        teacher.setSchool(getCellValueAsString(row.getCell(6)));
        teacher.setPhone(getCellValueAsString(row.getCell(7)));
        
        String expYears = getCellValueAsString(row.getCell(8));
        if (expYears != null && !expYears.isEmpty()) {
            try {
                teacher.setExperienceYears(Integer.parseInt(expYears));
            } catch (NumberFormatException e) {
                teacher.setExperienceYears(0);
            }
        }
        
        teacher.setCreatedAt(LocalDateTime.now());
        teacher.setUpdatedAt(LocalDateTime.now());
        
        teacherRepository.save(teacher);
    }

    private void createAdminProfile(User user, Row row) {
        Admin admin = new Admin();
        admin.setUserId(user.getId());
        admin.setFirstName(getCellValueAsString(row.getCell(3)));
        admin.setLastName(getCellValueAsString(row.getCell(4)));
        admin.setDepartment(getCellValueAsString(row.getCell(5)));
        
        String accessLevel = getCellValueAsString(row.getCell(6));
        if (accessLevel != null && !accessLevel.isEmpty()) {
            try {
                admin.setAccessLevel(Admin.AccessLevel.valueOf(accessLevel));
            } catch (IllegalArgumentException e) {
                admin.setAccessLevel(Admin.AccessLevel.STANDARD);
            }
        }
        
        admin.setCreatedAt(LocalDateTime.now());
        admin.setUpdatedAt(LocalDateTime.now());
        
        adminRepository.save(admin);
    }

    private void createStudentProfileFromCSV(User user, CSVRecord record) {
        Student student = new Student();
        student.setUserId(user.getId());
        student.setFirstName(record.get("Prénom"));
        student.setLastName(record.get("Nom"));
        
        try {
            String classLevel = record.get("Classe");
            if (classLevel != null && !classLevel.isEmpty()) {
                student.setClassLevel(Student.ClassLevel.valueOf(classLevel));
            }
        } catch (Exception e) {
            student.setClassLevel(Student.ClassLevel.CE1);
        }
        
        student.setSchool(record.get("École"));
        
        try {
            String dob = record.get("Date de naissance");
            if (dob != null && !dob.isEmpty()) {
                student.setDateOfBirth(LocalDate.parse(dob, DATE_FORMATTER));
            }
        } catch (Exception e) {
            // Ignorer
        }
        
        student.setParentPhone(record.isMapped("Téléphone parent") ? record.get("Téléphone parent") : null);
        student.setParentEmail(record.isMapped("Email parent") ? record.get("Email parent") : null);
        student.setCreatedAt(LocalDateTime.now());
        student.setUpdatedAt(LocalDateTime.now());
        
        studentRepository.save(student);
    }

    private void createTeacherProfileFromCSV(User user, CSVRecord record) {
        Teacher teacher = new Teacher();
        teacher.setUserId(user.getId());
        teacher.setFirstName(record.get("Prénom"));
        teacher.setLastName(record.get("Nom"));
        teacher.setSubject(record.get("Matière"));
        teacher.setSchool(record.get("École"));
        teacher.setPhone(record.isMapped("Téléphone") ? record.get("Téléphone") : null);
        
        try {
            String expYears = record.get("Années d'expérience");
            if (expYears != null && !expYears.isEmpty()) {
                teacher.setExperienceYears(Integer.parseInt(expYears));
            }
        } catch (Exception e) {
            teacher.setExperienceYears(0);
        }
        
        teacher.setCreatedAt(LocalDateTime.now());
        teacher.setUpdatedAt(LocalDateTime.now());
        
        teacherRepository.save(teacher);
    }

    private void createAdminProfileFromCSV(User user, CSVRecord record) {
        Admin admin = new Admin();
        admin.setUserId(user.getId());
        admin.setFirstName(record.get("Prénom"));
        admin.setLastName(record.get("Nom"));
        admin.setDepartment(record.get("Département"));
        
        try {
            String accessLevel = record.get("Niveau d'accès");
            if (accessLevel != null && !accessLevel.isEmpty()) {
                admin.setAccessLevel(Admin.AccessLevel.valueOf(accessLevel));
            }
        } catch (Exception e) {
            admin.setAccessLevel(Admin.AccessLevel.STANDARD);
        }
        
        admin.setCreatedAt(LocalDateTime.now());
        admin.setUpdatedAt(LocalDateTime.now());
        
        adminRepository.save(admin);
    }

    private void fillExcelRow(Row row, User user) {
        int cellNum = 0;
        
        row.createCell(cellNum++).setCellValue(user.getId());
        row.createCell(cellNum++).setCellValue(user.getEmail());
        row.createCell(cellNum++).setCellValue(user.getRole().name());
        
        // Récupérer le profil selon le rôle
        switch (user.getRole()) {
            case STUDENT:
                studentRepository.findByUserId(user.getId()).ifPresent(student -> {
                    row.createCell(3).setCellValue(student.getFirstName() != null ? student.getFirstName() : "");
                    row.createCell(4).setCellValue(student.getLastName() != null ? student.getLastName() : "");
                    row.createCell(5).setCellValue(student.getClassLevel() != null ? student.getClassLevel().name() : "");
                    row.createCell(6).setCellValue(student.getSchool() != null ? student.getSchool() : "");
                    row.createCell(7).setCellValue(student.getParentPhone() != null ? student.getParentPhone() : "");
                    row.createCell(8).setCellValue(student.getDateOfBirth() != null ? student.getDateOfBirth().toString() : "");
                });
                break;
            case TEACHER:
                teacherRepository.findByUserId(user.getId()).ifPresent(teacher -> {
                    row.createCell(3).setCellValue(teacher.getFirstName() != null ? teacher.getFirstName() : "");
                    row.createCell(4).setCellValue(teacher.getLastName() != null ? teacher.getLastName() : "");
                    row.createCell(5).setCellValue(teacher.getSubject() != null ? teacher.getSubject() : "");
                    row.createCell(6).setCellValue(teacher.getSchool() != null ? teacher.getSchool() : "");
                    row.createCell(7).setCellValue(teacher.getPhone() != null ? teacher.getPhone() : "");
                });
                break;
            case ADMIN:
                adminRepository.findByUserId(user.getId()).ifPresent(admin -> {
                    row.createCell(3).setCellValue(admin.getFirstName() != null ? admin.getFirstName() : "");
                    row.createCell(4).setCellValue(admin.getLastName() != null ? admin.getLastName() : "");
                    row.createCell(5).setCellValue(admin.getDepartment() != null ? admin.getDepartment() : "");
                });
                break;
            case DIRECTOR:
                // Directors not supported in import/export yet
                break;
        }
        
        row.createCell(9).setCellValue(user.getIsActive() ? "Actif" : "Inactif");
        row.createCell(10).setCellValue(user.getCreatedAt().toString());
    }

    private void fillCSVRecord(CSVPrinter printer, User user) throws Exception {
        List<String> record = new ArrayList<>();
        
        record.add(String.valueOf(user.getId()));
        record.add(user.getEmail());
        record.add(user.getRole().name());
        
        // Récupérer le profil
        switch (user.getRole()) {
            case STUDENT:
                Student student = studentRepository.findByUserId(user.getId()).orElse(null);
                if (student != null) {
                    record.add(student.getFirstName() != null ? student.getFirstName() : "");
                    record.add(student.getLastName() != null ? student.getLastName() : "");
                    record.add(student.getClassLevel() != null ? student.getClassLevel().name() : "");
                    record.add(student.getSchool() != null ? student.getSchool() : "");
                    record.add(student.getParentPhone() != null ? student.getParentPhone() : "");
                    record.add(student.getDateOfBirth() != null ? student.getDateOfBirth().toString() : "");
                } else {
                    record.add(""); record.add(""); record.add(""); record.add(""); record.add(""); record.add("");
                }
                break;
            case TEACHER:
                Teacher teacher = teacherRepository.findByUserId(user.getId()).orElse(null);
                if (teacher != null) {
                    record.add(teacher.getFirstName() != null ? teacher.getFirstName() : "");
                    record.add(teacher.getLastName() != null ? teacher.getLastName() : "");
                    record.add(teacher.getSubject() != null ? teacher.getSubject() : "");
                    record.add(teacher.getSchool() != null ? teacher.getSchool() : "");
                    record.add(teacher.getPhone() != null ? teacher.getPhone() : "");
                    record.add("");
                } else {
                    record.add(""); record.add(""); record.add(""); record.add(""); record.add(""); record.add("");
                }
                break;
            case ADMIN:
            case DIRECTOR:
            default:
                record.add(""); record.add(""); record.add(""); record.add(""); record.add(""); record.add("");
                break;
        }
        
        record.add(user.getIsActive() ? "Actif" : "Inactif");
        record.add(user.getCreatedAt().toString());
        
        printer.printRecord(record);
    }

    private CellStyle createHeaderStyle(Workbook workbook) {
        CellStyle style = workbook.createCellStyle();
        Font font = workbook.createFont();
        font.setBold(true);
        style.setFont(font);
        style.setFillForegroundColor(IndexedColors.GREY_25_PERCENT.getIndex());
        style.setFillPattern(FillPatternType.SOLID_FOREGROUND);
        return style;
    }

    private String getCellValueAsString(Cell cell) {
        if (cell == null) {
            return null;
        }
        
        switch (cell.getCellType()) {
            case STRING:
                return cell.getStringCellValue();
            case NUMERIC:
                if (DateUtil.isCellDateFormatted(cell)) {
                    return cell.getLocalDateTimeCellValue().toLocalDate().toString();
                } else {
                    return String.valueOf((long) cell.getNumericCellValue());
                }
            case BOOLEAN:
                return String.valueOf(cell.getBooleanCellValue());
            case FORMULA:
                return cell.getCellFormula();
            default:
                return "";
        }
    }
}

