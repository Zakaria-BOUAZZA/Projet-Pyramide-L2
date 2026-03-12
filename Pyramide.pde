char[][] dernierEtage(){
  char[][] c = new char[LAB_SIZE][LAB_SIZE];
  for(int i=0; i<LAB_SIZE; i++){
    for(int j=0; j<LAB_SIZE; j++){
      if(i>0 && i<LAB_SIZE-1 && j>0 && j<LAB_SIZE-1){
        c[j][i]='.';
      }else{
        c[j][i]='#';
      }
    }
  }
  return c;
}


PShape labyrinthes(){
  float hauteur = 0;
  float dec = 0;
  PShape laby = createShape();
  PImage interieur = loadImage("Intérieur.jpg");
  texture(interieur);
  char[][] temp = labyrinthe;
  for(float taille=45; taille>20; taille-=5){
    if(taille==40){
      labyrinthe[0][1] = '#';
    }
    if(taille==25){
      labyrinthe = dernierEtage();
    }
    laby.beginShape(QUADS);
    laby.noStroke();
    laby.texture(interieur);
    for(int i=0; i<LAB_SIZE; i++){
      for(int j=0; j<LAB_SIZE; j++){
        if(labyrinthe[i][j] == '#'){
          // Mur du haut
          if(i == 0 || labyrinthe[i-1][j] != '#'){
            if(sides[i][j][3] == 1 && taille!=25){
              laby.tint(255, 0, 0);
            }
            laby.vertex(dec+j*taille, dec+i*taille, hauteur, 0, 0);
            laby.vertex(dec+j*taille+taille, dec+i*taille, hauteur, 1, 0);
            laby.vertex(dec+j*taille+taille, dec+i*taille, hauteur+taille, 1, 1);
            laby.vertex(dec+j*taille, dec+i*taille, hauteur+taille, 0, 1);
          
            laby.vertex(dec+j*taille, dec+i*taille, hauteur+taille, 0, 0);
            laby.vertex(dec+j*taille+taille, dec+i*taille, hauteur+taille, 1, 0);
            laby.vertex(dec+j*taille+taille, dec+i*taille, hauteur+taille*2, 1, 1);
            laby.vertex(dec+j*taille, dec+i*taille, hauteur+taille*2, 0, 1);
            laby.tint(255);
          }
        
          // Mur du bas
          if(i == LAB_SIZE-1 || labyrinthe[i+1][j] != '#'){
            if(sides[i][j][0] == 1 && taille!=25){
              laby.tint(0, 255, 0);
            }
            laby.vertex(dec+j*taille,dec+i*taille+taille, hauteur, 0, 0);
            laby.vertex(dec+j*taille+taille, dec+i*taille+taille, hauteur, 1, 0);
            laby.vertex(dec+j*taille+taille, dec+i*taille+taille, hauteur+taille, 1, 1);
            laby.vertex(dec+j*taille, dec+i*taille+taille, hauteur+taille, 0, 1);
          
            laby.vertex(dec+j*taille, dec+i*taille+taille, hauteur+taille, 0, 0);
            laby.vertex(dec+j*taille+taille, dec+i*taille+taille, hauteur+taille, 1, 0);
            laby.vertex(dec+j*taille+taille, dec+i*taille+taille, hauteur+taille*2, 1, 1);
            laby.vertex(dec+j*taille, dec+i*taille+taille, hauteur+taille*2, 0, 1);
            laby.tint(255);
          }
        
          // Mur gauche
          if(j == 0 || labyrinthe[i][j-1] != '#'){
            if(sides[i][j][1] == 1 && taille!=25){
              laby.tint(0, 0, 255);
            }
            laby.vertex(dec+j*taille, dec+i*taille, hauteur, 0, 0);
            laby.vertex(dec+j*taille, dec+i*taille+taille, hauteur, 1, 0);
            laby.vertex(dec+j*taille, dec+i*taille+taille, hauteur+taille, 1, 1);
            laby.vertex(dec+j*taille, dec+i*taille, hauteur+taille, 0, 1);
          
            laby.vertex(dec+j*taille, dec+i*taille, hauteur+taille, 0, 0);
            laby.vertex(dec+j*taille, dec+i*taille+taille, hauteur+taille, 1, 0);
            laby.vertex(dec+j*taille, dec+i*taille+taille, hauteur+taille*2, 1, 1);
            laby.vertex(dec+j*taille, dec+i*taille, hauteur+taille*2, 0, 1);
            laby.tint(255);
          }
        
          // Mur droit
          if(j == LAB_SIZE-1 || labyrinthe[i][j+1] != '#'){
            if(sides[i][j][2] == 1 && taille!=25){
              laby.tint(255, 255, 0);
            }
            laby.vertex(dec+j*taille+taille, dec+i*taille, hauteur, 0, 0);
            laby.vertex(dec+j*taille+taille, dec+i*taille+taille, hauteur, 1, 0);
            laby.vertex(dec+j*taille+taille, dec+i*taille+taille, hauteur+taille, 1, 1);
            laby.vertex(dec+j*taille+taille, dec+i*taille, hauteur+taille, 0, 1);
          
            laby.vertex(dec+j*taille+taille, dec+i*taille, hauteur+taille, 0, 0);
            laby.vertex(dec+j*taille+taille, dec+i*taille+taille, hauteur+taille, 1, 0);
            laby.vertex(dec+j*taille+taille, dec+i*taille+taille, hauteur+taille*2, 1, 1);
            laby.vertex(dec+j*taille+taille, dec+i*taille, hauteur+taille*2, 0, 1);
            laby.tint(255);
          }
          
          // Sol du mur
          laby.vertex(dec+j*taille, dec+i*taille, hauteur, 0, 0);
          laby.vertex(dec+j*taille+taille, dec+i*taille, hauteur, 1, 0);
          laby.vertex(dec+j*taille+taille, dec+i*taille+taille, hauteur, 1, 1);
          laby.vertex(dec+j*taille, dec+i*taille+taille, hauteur, 0, 1);
        
          // Plafond du mur
          laby.vertex(dec+j*taille, dec+i*taille, hauteur+taille*2, 0, 0);
          laby.vertex(dec+j*taille+taille, dec+i*taille, hauteur+taille*2, 1, 0);
          laby.vertex(dec+j*taille+taille, dec+i*taille+taille, hauteur+taille*2, 1, 1);
          laby.vertex(dec+j*taille, dec+i*taille+taille, hauteur+taille*2, 0, 1);
        }
      }
    }
    laby.endShape();
    hauteur += 2*taille+0.1;
    dec += 52.5;
    
    if(taille==25){
      labyrinthe = temp;
    }
  }
  return laby;
}


PShape solCouloirs(){
  float dec = 0;
  float hauteur = 0;
  PShape solLaby = createShape();
  PImage sol = loadImage("Sol.jpg");
  texture(sol);
  char[][] temp = labyrinthe;
  for(float taille=45; taille>20; taille-=5){
    if(taille==45){
      labyrinthe[0][1] = ' ';
    }
    if(taille==40){
      labyrinthe[0][1] = '#';
    }
    if(taille==25){
      labyrinthe = dernierEtage();
    }
    solLaby.beginShape(QUADS);
    solLaby.noStroke();
    solLaby.texture(sol);
    for(int i=0; i<LAB_SIZE; i++){
      for(int j=0; j<LAB_SIZE; j++){
        if(labyrinthe[i][j] != '#'){
          // Sol du couloir
          solLaby.vertex(dec+j*taille, dec+i*taille, hauteur, 0, 0);
          solLaby.vertex(dec+j*taille+taille, dec+i*taille, hauteur, 1, 0);
          solLaby.vertex(dec+j*taille+taille, dec+i*taille+taille, hauteur, 1, 1);
          solLaby.vertex(dec+j*taille, dec+i*taille+taille, hauteur, 0, 1);
        
          // Plafond du couloir
          solLaby.vertex(dec+j*taille, dec+i*taille, hauteur+taille*2, 0, 0);
          solLaby.vertex(dec+j*taille+taille, dec+i*taille, hauteur+taille*2, 1, 0);
          solLaby.vertex(dec+j*taille+taille, dec+i*taille+taille, hauteur+taille*2, 1, 1);
          solLaby.vertex(dec+j*taille, dec+i*taille+taille, hauteur+taille*2, 0, 1);
        }
      }
    }
    solLaby.endShape();
    hauteur += 2*taille+0.1;
    dec += 52.5;
    if(taille==25){
      labyrinthe = temp;
    }
  }
  return solLaby;
}


PShape facade(){
  PImage exterieur = loadImage("Extérieur.jpg");
  texture(exterieur);
  
  float hauteur = 0;
  PShape facade = createShape();
  float longueur = 10;
  float largeur = 10;
  float decalageX, decalageY;
  for(int n=0; n<100; n++){
    facade.beginShape(QUADS);
    facade.noStroke();
    facade.texture(exterieur);
    facade.tint(255, 252, 180);
    for(int i=0; i<125-n; i++){
      for(int j=0; j<125-n; j++){
        decalageX = -95-60 + 5*n;
        decalageY = -95-60 + 5*n;
        
        if(i==0 || i==124-n || j==0 || j==124-n){
          decalageX += j*longueur;
          decalageY += i*longueur;
          
          if(i==0 && hauteur<90 && decalageX+longueur>45 && decalageX<45){
            longueur = 5;
          }
          
          // Mur droit de l'entrée 
          if((decalageX==45 || decalageX+5==45) && i==0 && decalageY<0){
            for(int z=0; z<hauteur; z+=5){
              facade.vertex(45, decalageY, z, 0, 0);
              facade.vertex(45, decalageY+5, z, 1, 0);
              facade.vertex(45, decalageY+5, z+5, 1, 1);
              facade.vertex(45, decalageY, z+5, 0, 1);
            }
          }
          
          if(i==0 && hauteur<90 && decalageX+longueur>90 && decalageX<90){
            decalageX += 5;
            longueur = 5;
          }
          
          // Mur gauche de l'entrée
          if((decalageX==90 || decalageX+5==90) && i==0 && decalageY<0){
            for(int z=0; z<hauteur; z+=5){
              facade.vertex(90, decalageY, z, 0, 0);
              facade.vertex(90, decalageY+5, z, 1, 0);
              facade.vertex(90, decalageY+5, z+5, 1, 1);
              facade.vertex(90, decalageY, z+5, 0, 1);
            }
          }
          
          // Mur du haut de l'entrée
          if(decalageX>=45 && decalageX<=90 && i==0 && hauteur==90){
            for(int z=0; z>decalageY; z-=10){
              facade.vertex(decalageX, z-10, hauteur, 0, 0);
              facade.vertex(decalageX+longueur, z-10, hauteur, 1, 0);
              facade.vertex(decalageX+longueur, z, hauteur, 1, 1);
              facade.vertex(decalageX, z, hauteur, 0, 1);
            }
          }
          
          if(decalageX+longueur>45 && decalageX<90 && hauteur<90 && i==0){
            continue;
          }  
          
          // Mur du haut
          facade.vertex(decalageX, decalageY, hauteur, 0, 0);
          facade.vertex(decalageX+longueur, decalageY, hauteur, 1, 0);
          facade.vertex(decalageX+longueur, decalageY, hauteur+5, 1, 1);
          facade.vertex(decalageX, decalageY, hauteur+5, 0, 1);
        
          // Mur du bas
          facade.vertex(decalageX, decalageY+largeur, hauteur, 0, 0);
          facade.vertex(decalageX+longueur, decalageY+largeur, hauteur, 1, 0);
          facade.vertex(decalageX+longueur, decalageY+largeur, hauteur+5, 1, 1);
          facade.vertex(decalageX, decalageY+largeur, hauteur+5, 0, 1);
        
          // Mur gauche
          facade.vertex(decalageX, decalageY, hauteur, 0, 0);
          facade.vertex(decalageX, decalageY+largeur, hauteur, 1, 0);
          facade.vertex(decalageX, decalageY+largeur, hauteur+5, 1, 1);
          facade.vertex(decalageX, decalageY, hauteur+5, 0, 1);
       
          // Mur droit
          facade.vertex(decalageX+longueur, decalageY, hauteur, 0, 0);
          facade.vertex(decalageX+longueur, decalageY+largeur, hauteur, 1, 0);
          facade.vertex(decalageX+longueur, decalageY+largeur, hauteur+5, 1, 1);
          facade.vertex(decalageX+longueur, decalageY, hauteur+5, 0, 1);

          // Sol
          facade.vertex(decalageX, decalageY, hauteur, 0, 0);
          facade.vertex(decalageX+longueur, decalageY, hauteur, 1, 0);
          facade.vertex(decalageX+longueur, decalageY+largeur, hauteur, 1, 1);
          facade.vertex(decalageX, decalageY+largeur, hauteur, 0, 1);
        
          // Plafond
          facade.vertex(decalageX, decalageY, hauteur+5, 0, 0);
          facade.vertex(decalageX+longueur, decalageY, hauteur+5, 1, 0);
          facade.vertex(decalageX+longueur, decalageY+largeur, hauteur+5, 1, 1);
          facade.vertex(decalageX, decalageY+largeur, hauteur+5, 0, 1);
          
          if(longueur == 5){ longueur = 10; }
        }
      }
    }
    hauteur += 5;
    facade.endShape();
  }
  return facade;
}


PShape sommet(){
  PShape p = createShape();
  p.beginShape(TRIANGLES);
  p.fill(168, 167, 143);
  
  // Triangle du haut
  p.vertex(340+130, 340+130, 500+130);
  p.vertex(340+260, 340, 500);
  p.vertex(340, 340, 500);
    
  // Triangle du bas
  p.vertex(340+130, 340+130, 500+130);
  p.vertex(340+260, 340+260, 500);
  p.vertex(340, 340+260, 500);
            
  // Triangle du côté gauche
  p.vertex(340+130, 340+130, 500+130);
  p.vertex(340, 340+260, 500);
  p.vertex(340, 340, 500);
            
  // Triangle du côté droit
  p.vertex(340+130, 340+130, 500+130);
  p.vertex(340+260, 340+260, 500);
  p.vertex(340+260, 340, 500);
  p.endShape();
  return p;
}


PShape pyramide(){
  PShape p = createShape(GROUP);
  p.addChild(labyrinthes());
  p.addChild(solCouloirs());
  p.addChild(facade());
  p.addChild(sommet());
  return p;
}
