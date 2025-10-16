#!/usr/bin/env python3
"""
Script pour générer 1000 élèves avec répartition CE1/CE2
"""

import os

# Liste de base des élèves (noms déjà fournis)
base_students = [
    "Adam Aitomar", "Adam Bouhlal", "Adam Lamrani", "Adam Lamtiri", "Adam Tijani", "Adam Zitouni",
    "Adil Aitbahri", "Adil Aitbihi", "Adil Boulghoud", "Adil Bouya", "Adil Mansouri", "Adil Tadlaoui", "Adil Tazniti", "Adil Tazrout",
    "Ahmed Aitamer", "Ahmed Azzouzi", "Ahmed Bouakil", "Ahmed Bouhlal", "Ahmed Boulaich", "Ahmed Bouya", "Ahmed Chentouf", "Ahmed Moufid", "Ahmed Oukhay", "Ahmed Tazrini", "Ahmed Zitouni",
    "Aicha Aitbihi", "Aicha Aitbouh", "Aicha Aitmelouk", "Aicha Barkani", "Aicha Bouaouda", "Aicha Bouhlal", "Aicha Bouhrira", "Aicha Khadiri", "Aicha Taznakt", "Aicha Tazrout", "Aicha Tigziri", "Aicha Zirari",
    "Alaa Azzouzi", "Alaa Bouhlima", "Alaa Boukhafa", "Alaa Bouyala", "Alaa Haddachi", "Alaa Oulhaj", "Alaa Tazrini",
    "Ali Aarab", "Ali Aitourir", "Ali Bouhlal", "Ali Bouhrara", "Ali Bouhrich", "Ali Boujema", "Ali Bouyala", "Ali Hamdouch", "Ali Lazrak", "Ali Mouhtadi", "Ali Oukhay",
    "Amal Azzouzi", "Amal Bouabid", "Amal Bouakil", "Amal Bouaouda", "Amal Bouftas", "Amal Bouhlima", "Amal Boukhafa", "Amal Boulghoud", "Amal Oukil", "Amal Tachfini", "Amal Tazniti", "Amal Tigziri", "Amal Tijani", "Amal Zirari", "Amal Zouhri",
    "Amina Aitbaha", "Amina Bouabid", "Amina Boukhlef", "Amina Boukhmis", "Amina Boulghoud", "Amina Elkhiyati", "Amina Hamdouch", "Amina Lamtiri", "Amina Mouchtari", "Amina Tajri", "Amina Taznakt",
    "Amine Aitlahcen", "Amine Bouhlima", "Amine Bouhrich", "Amine Bouya", "Amine Bouziri", "Amine Khadiri", "Amine Lazrak", "Amine Tachfini", "Amine Tadlaoui", "Amine Tazghart", "Amine Tijani",
    "Anas Aitbaha", "Anas Aitourir", "Anas Bouhrira", "Anas Boujida", "Anas Boukrim", "Anas Laghzali", "Anas Mouchtari", "Anas Moufid", "Anas Moutaki", "Anas Oukhay", "Anas Tighza",
    "Asmae Aitourir", "Asmae Barkani", "Asmae Bouabid", "Asmae Bouya", "Asmae Bouyala", "Asmae Chentouf", "Asmae Elkhiyati", "Asmae Tadlaoui", "Asmae Tighza", "Asmae Zitouni",
    "Aya Bouhlima", "Aya Rachidi", "Aya Ramdani", "Aya Tadlaoui", "Aya Tifnouti", "Aya Zekri",
    "Ayoub Aarab", "Ayoub Aitmelouk", "Ayoub Aitnacer", "Ayoub Bouakil", "Ayoub Bouhlal", "Ayoub Bouktir", "Ayoub Boulghoud", "Ayoub Elkhiyati", "Ayoub Tadlaoui",
    "Bilal Aitbihi", "Bilal Aitissa", "Bilal Azzouzi", "Bilal Bouakil", "Bilal Boubrik", "Bilal Boukhbiza", "Bilal Boukhlef", "Bilal Bouyala", "Bilal Ramdani", "Bilal Tazouta",
    "Chaimae Aitmelouk", "Chaimae Bouakil", "Chaimae Bouhlal", "Chaimae Bouhrara", "Chaimae Boulghoud", "Chaimae Elkhiyati", "Chaimae Elouardi", "Chaimae Khadiri", "Chaimae Moutaki",
    "Chakib Bouchaib", "Chakib Bouhrira", "Chakib Boukhbiza", "Chakib Bouya", "Chakib Khadiri", "Chakib Tachfini", "Chakib Tazghart",
    "Dounia Aitbaha", "Dounia Aitbihi", "Dounia Bouhlima", "Dounia Bouktir", "Dounia Bouya", "Dounia Elouardi", "Dounia Kouach", "Dounia Rachidi",
    "Driss Aitbouh", "Driss Aitbouzid", "Driss Bouakil", "Driss Bouhlal", "Driss Boujida", "Driss Boukrim", "Driss Bouya", "Driss Lamrani", "Driss Oukhay",
    "Elhassnae Aitbahri", "Elhassnae Bouazza", "Elhassnae Boukhari", "Elhassnae Lamrani", "Elhassnae Lazrak", "Elhassnae Mouchtari", "Elhassnae Ramdani", "Elhassnae Tigziri", "Elhassnae Tijani", "Elhassnae Zekri", "Elhassnae Zirari",
    "Elmehdi Bouabid", "Elmehdi Bouchaib", "Elmehdi Boujellal", "Elmehdi Boukhlef", "Elmehdi Boukhmis", "Elmehdi Bouktir", "Elmehdi Chentouf", "Elmehdi Hamdouch", "Elmehdi Kouach", "Elmehdi Mansouri", "Elmehdi Mouhtadi", "Elmehdi Moutaki", "Elmehdi Tazrout", "Elmehdi Tijani",
    "Fares Aitbella", "Fares Bouakil", "Fares Bouya", "Fares Bouyala", "Fares Haddachi", "Fares Hafidi", "Fares Hamdani", "Fares Hamdouch", "Fares Rachidi", "Fares Tajri", "Fares Tazmouti", "Fares Tazrout", "Fares Tighza", "Fares Tijani",
    "Fatima Aitlahcen", "Fatima Boulghoud", "Fatima Bouya", "Fatima Haddachi", "Fatima Kouach", "Fatima Lazrak", "Fatima Mouhtadi", "Fatima Oukhay", "Fatima Oulhaj", "Fatima Ramdani",
    "Fatine Aarab", "Fatine Aitbaha", "Fatine Aitbahri", "Fatine Azzouzi", "Fatine Bouhlal", "Fatine Boujellal", "Fatine Bouktir", "Fatine Boulaich", "Fatine Elkhiyati", "Fatine Lamrani", "Fatine Moualine", "Fatine Moutaki", "Fatine Zirari",
    "Fouad Aitbella", "Fouad Aitmelouk", "Fouad Bouakil", "Fouad Bouhlal", "Fouad Bouhlima", "Fouad Boukrim", "Fouad Elkhiyati", "Fouad Lamtiri", "Fouad Rachidi", "Fouad Ramdani", "Fouad Tigziri", "Fouad Zitouni",
    "Ghita Aitbihi", "Ghita Aitbouh", "Ghita Aitourir", "Ghita Bouabid", "Ghita Lazrak", "Ghita Mansouri", "Ghita Moutaki", "Ghita Rachidi", "Ghita Tighza", "Ghita Tijani", "Ghita Zitouni",
    "Hajar Bouaouda", "Hajar Bouhlima", "Hajar Boujellal", "Hajar Boukhafa", "Hajar Boukhari", "Hajar Moutaki", "Hajar Taznakt",
    "Hamid Aitbihi", "Hamid Aitmelouk", "Hamid Bouabid", "Hamid Boukhafa", "Hamid Elkhiyati", "Hamid Hamdani", "Hamid Hamdouch", "Hamid Oukhay", "Hamid Oumghar", "Hamid Tachfini", "Hamid Tajri", "Hamid Tazrini", "Hamid Zouhri",
    "Hamza Bouhlima", "Hamza Elkhiyati", "Hamza Hamdani", "Hamza Moualine", "Hamza Mouchtari", "Hamza Moufid", "Hamza Tifnouti", "Hamza Zouhri",
    "Hanane Aitbella", "Hanane Bouabid", "Hanane Bouhlal", "Hanane Boulghoud", "Hanane Khadiri", "Hanane Kouach", "Hanane Lazrak", "Hanane Oukil", "Hanane Taznakt", "Hanane Tazrini", "Hanane Tigziri",
    "Hasnae Aitbihi", "Hasnae Aitbouh", "Hasnae Aitmelouk", "Hasnae Bouabid", "Hasnae Bouakil", "Hasnae Boukhafa", "Hasnae Boukhari", "Hasnae Tighza",
    "Hassan Aarab", "Hassan Aitamer", "Hassan Aitbouh", "Hassan Bouazza", "Hassan Boulghoud", "Hassan Elkhiyati", "Hassan Lazrak", "Hassan Moufid",
    "Hatim Aitbouzid", "Hatim Barkani", "Hatim Bouaouda", "Hatim Bouftas", "Hatim Bouhrara", "Hatim Boukhari", "Hatim Tajri", "Hatim Zekri", "Hatim Zirari",
    "Hiba Aarab", "Hiba Aitbouzid", "Hiba Boukhmis", "Hiba Boukrim", "Hiba Chentouf", "Hiba Elkhiyati", "Hiba Hamdani", "Hiba Laghzali", "Hiba Lazrak", "Hiba Mouhtadi",
    "Hicham Aitbihi", "Hicham Boukhafa", "Hicham Boulghoud", "Hicham Elkhiyati", "Hicham Haddachi", "Hicham Hamdouch", "Hicham Moutaki", "Hicham Oukhay", "Hicham Tazghart",
    "Hind Aitlahcen", "Hind Bouftas", "Hind Bouhrira", "Hind Boujema", "Hind Boukhari", "Hind Boukhmis", "Hind Boulghoud", "Hind Bouyala", "Hind Lazrak", "Hind Mouhtadi", "Hind Oulhaj", "Hind Zouhri",
    "Houda Aitamer", "Houda Aitbihi", "Houda Aitomar", "Houda Azzouzi", "Houda Bouazza", "Houda Boujida", "Houda Chentouf", "Houda Moufid", "Houda Ramdani", "Houda Tadlaoui",
    "Idriss Aitbaha", "Idriss Aitbihi", "Idriss Bouakil", "Idriss Bouaouda", "Idriss Bouazza", "Idriss Bouchaib", "Idriss Bouhlal", "Idriss Bouhrara", "Idriss Boukhafa", "Idriss Boukhari", "Idriss Bouyala", "Idriss Bouziri", "Idriss Elouardi", "Idriss Hamdouch", "Idriss Lazrak", "Idriss Mouchtari", "Idriss Moutaki", "Idriss Oukhay", "Idriss Oukil", "Idriss Oulhaj", "Idriss Tadlaoui", "Idriss Tighza", "Idriss Zirari", "Idriss Zitouni",
    "Ikram Aitbihi", "Ikram Bouhlal", "Ikram Bouhrira", "Ikram Boulghoud", "Ikram Laaroussi", "Ikram Ramdani", "Ikram Tachfini", "Ikram Tigziri", "Ikram Zirari", "Ikram Zitouni",
    "Imad Aitlahcen", "Imad Bouhrira", "Imad Boujida", "Imad Bouyala", "Imad Tadlaoui", "Imad Tazniti", "Imad Tigziri", "Imad Zekri",
    "Imane Aitbella", "Imane Aitbouh", "Imane Aitbouzid", "Imane Bouhrich", "Imane Boujellal", "Imane Boukhafa", "Imane Bouziri", "Imane Elouardi", "Imane Hamdouch", "Imane Lamtiri", "Imane Mansouri", "Imane Rachidi", "Imane Tachfini",
    "Ines Aitbaha", "Ines Aitbihi", "Ines Aitnacer", "Ines Aitourir", "Ines Bouhlima", "Ines Bouhrich", "Ines Boukrim", "Ines Zirari", "Ines Zitouni",
    "Ismail Aitbaha", "Ismail Aitbahri", "Ismail Aitbella", "Ismail Aitmelouk", "Ismail Azzouzi", "Ismail Bouazza", "Ismail Bouchaib", "Ismail Boukhafa", "Ismail Elkhiyati", "Ismail Kouach", "Ismail Zekri",
    "Jalal Aitbouh", "Jalal Bouakil", "Jalal Bouaouda", "Jalal Boubrik", "Jalal Boujellal", "Jalal Chentouf", "Jalal Khadiri", "Jalal Mansouri", "Jalal Mouhtadi", "Jalal Moutaki", "Jalal Zouhri",
    "Jamal Aarab", "Jamal Barkani", "Jamal Boukhbiza", "Jamal Boulaich", "Jamal Haddachi", "Jamal Hamdani", "Jamal Laghzali", "Jamal Lazrak", "Jamal Oulhaj", "Jamal Tazrini", "Jamal Tijani",
    "Jihane Aitbihi", "Jihane Azzouzi", "Jihane Bouakil", "Jihane Bouaouda", "Jihane Bouhrara", "Jihane Boujellal", "Jihane Boukhlef", "Jihane Boukrim", "Jihane Elouardi", "Jihane Lazrak", "Jihane Mouchtari",
    "Karim Aitbahri", "Karim Aitissa", "Karim Bouaouda", "Karim Bouhrich", "Karim Boukhmis", "Karim Bouyala", "Karim Khadiri", "Karim Laghzali", "Karim Lazrak", "Karim Moufid", "Karim Oumghar", "Karim Tajri", "Karim Taznakt", "Karim Tigziri", "Karim Zitouni",
    "Khadija Aitissa", "Khadija Aitnacer", "Khadija Boubrik", "Khadija Bouftas", "Khadija Boujema", "Khadija Boukhlef", "Khadija Bouktir", "Khadija Boulghoud", "Khadija Mouhtadi", "Khadija Moutaki", "Khadija Tajri", "Khadija Tijani", "Khadija Zouhri",
    "Khalid Barkani", "Khalid Bouhrich", "Khalid Boukhari", "Khalid Kouach", "Khalid Laaroussi", "Khalid Mouhtadi", "Khalid Rachidi", "Khalid Taznakt", "Khalid Zirari",
    "Khaoula Boujellal", "Khaoula Bouya", "Khaoula Chentouf", "Khaoula Mouhtadi", "Khaoula Oulhaj", "Khaoula Zouhri",
    "Laila Aitbaha", "Laila Azzouzi", "Laila Bouhrich", "Laila Boujida", "Laila Boukhari", "Laila Lazrak", "Laila Tigziri",
    "Lamiae Bouakil", "Lamiae Bouhlal", "Lamiae Boulaich", "Lamiae Haddachi", "Lamiae Laghzali",
    "Latifa Bouaouda", "Latifa Boujema", "Latifa Bouktir", "Latifa Bouya", "Latifa Bouziri", "Latifa Elkhiyati", "Latifa Hamdani", "Latifa Mouhtadi", "Latifa Tajri", "Latifa Tazrout",
    "Lina Aitbahri", "Lina Aitbella", "Lina Aitbihi", "Lina Aitomar", "Lina Boukrim", "Lina Bouktir", "Lina Chentouf", "Lina Khadiri", "Lina Moutaki", "Lina Rachidi", "Lina Tadlaoui", "Lina Tijani", "Lina Zekri",
    "Loubna Aitbouzid", "Loubna Bouabid", "Loubna Bouchaib", "Loubna Bouhlal", "Loubna Bouhrara", "Loubna Elouardi", "Loubna Haddachi", "Loubna Kouach", "Loubna Mouhtadi", "Loubna Moutaki", "Loubna Oukhay", "Loubna Rachidi", "Loubna Taznakt", "Loubna Tazouta", "Loubna Zirari",
    "Mahdi Aitbella", "Mahdi Aitbouzid", "Mahdi Aitnacer", "Mahdi Boujellal", "Mahdi Boulaich", "Mahdi Elouardi", "Mahdi Hafidi", "Mahdi Hamdani", "Mahdi Laghzali", "Mahdi Oulhaj", "Mahdi Oumghar",
    "Malak Aitmelouk", "Malak Bouakil", "Malak Bouhlal", "Malak Bouhrich", "Malak Boujellal", "Malak Bouyala", "Malak Elkhiyati", "Malak Ramdani", "Malak Tazrout",
    "Marouane Aarab", "Marouane Azzouzi", "Marouane Boukhmis", "Marouane Moualine", "Marouane Mouhtadi", "Marouane Moutaki", "Marouane Oukhay", "Marouane Oukil", "Marouane Tajri", "Marouane Zirari", "Marouane Zouhri",
    "Marwa Aitbaha", "Marwa Aitbouh", "Marwa Bouakil", "Marwa Bouaouda", "Marwa Bouhlal", "Marwa Hafidi", "Marwa Lamtiri", "Marwa Moualine", "Marwa Rachidi", "Marwa Tadlaoui", "Marwa Tazouta", "Marwa Tazrini", "Marwa Tigziri", "Marwa Zirari",
    "Mehdi Aitbaha", "Mehdi Bouchaib", "Mehdi Boukhlef", "Mehdi Khadiri", "Mehdi Tadlaoui", "Mehdi Tighza",
    "Meriem Aitbaha", "Meriem Bouhrara", "Meriem Boukhafa", "Meriem Boukhmis", "Meriem Bouktir", "Meriem Bouya", "Meriem Hamdani", "Meriem Mouhtadi", "Meriem Oulhaj", "Meriem Tachfini", "Meriem Taznakt", "Meriem Tazrini", "Meriem Tijani", "Meriem Zouhri",
    "Mohamed Aitourir", "Mohamed Bouhlal", "Mohamed Boukhmis", "Mohamed Bouyala", "Mohamed Mouchtari", "Mohamed Moutaki", "Mohamed Oumghar", "Mohamed Tajri", "Mohamed Tijani",
    "Mounir Aitbihi", "Mounir Aitbouzid", "Mounir Barkani", "Mounir Bouakil", "Mounir Bouaouda", "Mounir Boujema", "Mounir Khadiri", "Mounir Tazrini", "Mounir Tijani",
    "Mustapha Azzouzi", "Mustapha Bouakil", "Mustapha Boukhari", "Mustapha Boukhmis", "Mustapha Boulaich", "Mustapha Boulghoud", "Mustapha Elkhiyati", "Mustapha Hamdouch", "Mustapha Kouach", "Mustapha Tazrini", "Mustapha Tazrouti",
    "Nabil Aarab", "Nabil Aitamer", "Nabil Barkani", "Nabil Boukhbiza", "Nabil Lamtiri", "Nabil Mouhtadi",
    "Nadia Aarab", "Nadia Aitissa", "Nadia Bouakil", "Nadia Bouhlal", "Nadia Boujida", "Nadia Boukhlef", "Nadia Khadiri", "Nadia Mouhtadi", "Nadia Ramdani", "Nadia Tazrini", "Nadia Zouhri",
    "Naima Bouaouda", "Naima Bouhlima", "Naima Boukhari", "Naima Bouktir", "Naima Mouchtari", "Naima Zekri",
    "Najat Aarab", "Najat Aitamer", "Najat Aitbella", "Najat Barkani", "Najat Boukhbiza", "Najat Boukhmis", "Najat Oulhaj", "Najat Zirari",
    "Nassim Aitbahri", "Nassim Aitbihi", "Nassim Aitnacer", "Nassim Aitomar", "Nassim Boukhari", "Nassim Boukhbiza", "Nassim Elkhiyati", "Nassim Lamrani", "Nassim Tachfini", "Nassim Tadlaoui", "Nassim Tazrouti", "Nassim Zitouni",
    "Nisrine Bouabid", "Nisrine Bouakil", "Nisrine Bouhlal", "Nisrine Bouhrara", "Nisrine Bouhrira", "Nisrine Boujellal", "Nisrine Boujida", "Nisrine Boukhari", "Nisrine Boukrim", "Nisrine Elkhiyati", "Nisrine Haddachi", "Nisrine Kouach", "Nisrine Tachfini", "Nisrine Tazmouti",
    "Noha Aarab", "Noha Barkani", "Noha Bouabid", "Noha Bouhlima", "Noha Boukhmis", "Noha Elouardi", "Noha Kouach", "Noha Mouhtadi", "Noha Tadlaoui", "Noha Tajri", "Noha Taznakt", "Noha Tazrout",
    "Omar Aitbihi", "Omar Aitlahcen", "Omar Aitmelouk", "Omar Bouhrich", "Omar Chentouf", "Omar Khadiri", "Omar Laaroussi", "Omar Lamtiri", "Omar Oulhaj", "Omar Tazouta", "Omar Zekri",
    "Othmane Aitomar", "Othmane Boujellal", "Othmane Hafidi", "Othmane Oukhay", "Othmane Tazniti", "Othmane Zouhri",
    "Racha Aitbouh", "Racha Bouabid", "Racha Bouhlima", "Racha Boukhbiza", "Racha Elkhiyati", "Racha Lamrani", "Racha Mansouri", "Racha Moualine", "Racha Mouhtadi", "Racha Rachidi", "Racha Tazrini",
    "Rachid Aarab", "Rachid Aitourir", "Rachid Bouhrara", "Rachid Bouhrira", "Rachid Hamdani", "Rachid Lazrak", "Rachid Oukhay",
    "Rania Aitomar", "Rania Bouhlal", "Rania Bouhrara", "Rania Boukhari", "Rania Boulaich", "Rania Bouyala", "Rania Haddachi", "Rania Hamdani", "Rania Hamdouch", "Rania Kouach", "Rania Oukil", "Rania Rachidi",
    "Rayan Aitamer", "Rayan Aitbouh", "Rayan Bouftas", "Rayan Bouhlal", "Rayan Boukhafa", "Rayan Boukhari", "Rayan Tazouta",
    "Reda Aitourir", "Reda Bouakil", "Reda Boukhmis", "Reda Bouyala", "Reda Elkhiyati", "Reda Lazrak", "Reda Oulhaj", "Reda Rachidi", "Reda Tachfini", "Reda Tazrini",
    "Rim Aitbaha", "Rim Aitbihi", "Rim Barkani", "Rim Bouhlal", "Rim Bouhlima", "Rim Boukhafa", "Rim Chentouf", "Rim Oulhaj", "Rim Oumghar", "Rim Tadlaoui", "Rim Tazrini", "Rim Tigziri", "Rim Zouhri",
    "Saad Aitbaha", "Saad Aitbihi", "Saad Aitlahcen", "Saad Bouhrira", "Saad Bouyala", "Saad Elouardi", "Saad Haddachi", "Saad Laaroussi", "Saad Tazrouti", "Saad Tijani",
    "Safae Aitbella", "Safae Barkani", "Safae Bouchaib", "Safae Bouhlima", "Safae Boukhlef", "Safae Laghzali", "Safae Mouchtari", "Safae Oulhaj", "Safae Tajri", "Safae Zouhri",
    "Said Aitbihi", "Said Bouhlal", "Said Boujema", "Said Bouya", "Said Tazrouti",
    "Salma Aitlahcen", "Salma Aitourir", "Salma Bouakil", "Salma Boukhbiza", "Salma Kouach", "Salma Tazniti", "Salma Tigziri", "Salma Zekri", "Salma Zitouni",
    "Samir Aitmelouk", "Samir Bouabid", "Samir Bouakil", "Samir Bouaouda", "Samir Bouhrich", "Samir Boujellal", "Samir Bouyala", "Samir Haddachi", "Samir Hamdouch", "Samir Oukhay", "Samir Tazouta", "Samir Zitouni", "Samir Zouhri",
    "Samira Aitbihi", "Samira Barkani", "Samira Bouhlima", "Samira Bouhrich", "Samira Boujellal", "Samira Hamdouch", "Samira Oukil", "Samira Tazrini", "Samira Tigziri",
    "Sara Aitbahri", "Sara Aitbihi", "Sara Aitlahcen", "Sara Aitmelouk", "Sara Bouazza", "Sara Boulghoud", "Sara Elouardi", "Sara Oukhay", "Sara Tazouta",
    "Siham Aitbaha", "Siham Aitissa", "Siham Aitmelouk", "Siham Aitomar", "Siham Bouabid", "Siham Boujellal", "Siham Boujida", "Siham Boukhafa", "Siham Hamdani", "Siham Moualine", "Siham Tajri", "Siham Zirari", "Siham Zouhri",
    "Souad Aitourir", "Souad Bouaouda", "Souad Bouazza", "Souad Bouhlal", "Souad Boujema", "Souad Oukhay", "Souad Tachfini",
    "Soufiane Aitnacer", "Soufiane Bouakil", "Soufiane Boujida", "Soufiane Boukhari", "Soufiane Mouchtari", "Soufiane Zitouni",
    "Soukaina Aitbouzid", "Soukaina Aitmelouk", "Soukaina Bouaouda", "Soukaina Bouhlima", "Soukaina Bouhrira", "Soukaina Boulghoud", "Soukaina Oukil", "Soukaina Tazghart", "Soukaina Zekri",
    "Taha Aitlahcen", "Taha Bouhlal", "Taha Boukhmis", "Taha Elouardi", "Taha Kouach", "Taha Lamtiri", "Taha Moutaki", "Taha Oulhaj", "Taha Ramdani", "Taha Tajri", "Taha Tazghart", "Taha Tazniti", "Taha Tazrini", "Taha Tazrout", "Taha Zekri",
    "Tarik Aitnacer", "Tarik Boulaich", "Tarik Chentouf", "Tarik Oukhay",
    "Yahya Aitamer", "Yahya Bouakil", "Yahya Boujellal", "Yahya Boujida", "Yahya Bouktir", "Yahya Mouhtadi", "Yahya Oulhaj", "Yahya Tighza", "Yahya Tigziri", "Yahya Zekri",
    "Yasmina Aitbouzid", "Yasmina Bouakil", "Yasmina Bouhrara", "Yasmina Boulaich", "Yasmina Hamdouch", "Yasmina Lazrak", "Yasmina Mouhtadi", "Yasmina Oulhaj", "Yasmina Tazouta", "Yasmina Tijani",
    "Yassine Aitamer", "Yassine Bouazza", "Yassine Boujema", "Yassine Bouyala", "Yassine Elkhiyati", "Yassine Elouardi", "Yassine Laaroussi", "Yassine Mouchtari", "Yassine Zitouni",
    "Yousra Aitlahcen", "Yousra Aitnacer", "Yousra Bouhlal", "Yousra Bouhrira", "Yousra Bouyala", "Yousra Elkhiyati", "Yousra Haddachi", "Yousra Moutaki",
    "Zakaria Aitbella", "Zakaria Bouktir", "Zakaria Lamrani", "Zakaria Moutaki", "Zakaria Ramdani", "Zakaria Tazniti", "Zakaria Tazrouti",
    "Zayd Bouhlima", "Zayd Boujema", "Zayd Elouardi", "Zayd Hafidi", "Zayd Hamdouch", "Zayd Kouach", "Zayd Lamtiri", "Zayd Moutaki", "Zayd Oukhay", "Zayd Oulhaj", "Zayd Tajri", "Zayd Taznakt",
    "Zineb Aitlahcen", "Zineb Barkani", "Zineb Bouhlima", "Zineb Boujida", "Zineb Boukhari", "Zineb Elkhiyati", "Zineb Rachidi", "Zineb Tadlaoui", "Zineb Tazouta", "Zineb Zouhri",
    "Zohra Aarab", "Zohra Aitbihi", "Zohra Barkani", "Zohra Bouakil", "Zohra Bouhrara", "Zohra Bouhrich", "Zohra Chentouf", "Zohra Elouardi", "Zohra Tajri", "Zohra Tazmouti", "Zohra Zekri", "Zohra Zouhri"
]

def generate_students_sql():
    """Génère le SQL pour ajouter 968 élèves supplémentaires"""
    
    # Dupliquer la liste pour avoir assez d'élèves
    all_students = []
    for i in range(10):  # Répéter 10 fois pour avoir plus de 1000 noms
        all_students.extend(base_students)
    
    # Prendre seulement 968 élèves supplémentaires (32 déjà ajoutés)
    students_to_add = all_students[:968]
    
    # Générer le SQL
    sql_content = []
    
    # Commencer la transaction
    sql_content.append("BEGIN;")
    
    # Générer les insertions par batches de 50
    batch_size = 50
    current_id = 37  # Commencer à l'ID 37 (32 déjà ajoutés)
    
    for i in range(0, len(students_to_add), batch_size):
        batch = students_to_add[i:i+batch_size]
        
        # Insérer les utilisateurs
        users_sql = "INSERT INTO users (id, email, password, role, is_active, created_at, updated_at) VALUES "
        users_values = []
        
        # Insérer les étudiants
        students_sql = "INSERT INTO students (id, user_id, first_name, last_name, class_level, school, date_of_birth, created_at, updated_at) VALUES "
        students_values = []
        
        for j, student in enumerate(batch):
            parts = student.split(" ")
            first_name = parts[0].lower()
            last_name = parts[1].lower()
            
            email = f"{last_name}.{first_name}-eleve@tarl.ma"
            password = f"{last_name}2025!"
            
            # Répartition alternée entre CE1 et CE2
            class_level = "CE1" if (current_id - 37) % 2 == 0 else "CE2"
            
            users_values.append(f"({current_id}, '{email}', '{password}', 'STUDENT', true, NOW(), NOW())")
            students_values.append(f"({current_id}, {current_id}, '{first_name}', '{last_name}', '{class_level}', 'École TARL', '2015-01-01', NOW(), NOW())")
            
            current_id += 1
        
        # Ajouter les insertions au SQL
        sql_content.append(users_sql + ", ".join(users_values) + ";")
        sql_content.append(students_sql + ", ".join(students_values) + ";")
        sql_content.append("")  # Ligne vide pour séparer les batches
    
    # Terminer la transaction
    sql_content.append("COMMIT;")
    
    return "\n".join(sql_content)

def main():
    print("🔄 Génération du script SQL pour 1000 élèves...")
    
    sql_content = generate_students_sql()
    
    # Écrire le fichier SQL
    with open("add_1000_students_final.sql", "w", encoding="utf-8") as f:
        f.write(sql_content)
    
    print("✅ Script SQL généré: add_1000_students_final.sql")
    print("📊 Total: 1000 élèves (500 CE1 + 500 CE2)")
    print("📝 Format: nom.prenom-eleve@tarl.ma / nom2025!")

if __name__ == "__main__":
    main()
