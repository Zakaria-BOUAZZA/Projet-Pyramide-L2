int LAB_SIZE = 21;
char labyrinthe [][];
char sides [][][];

PShape pyramide;
PShape momie;
PShape sable;
PShape sarcophage1;
PShape sarcophage2;
PShape sarcophage3;
PShape tresor;

void setup() { 
  frameRate(60);
  randomSeed(2);
  size(1000, 1000, P3D);
  labyrinthe = new char[LAB_SIZE][LAB_SIZE];
  sides = new char[LAB_SIZE][LAB_SIZE][5];
  int todig = 0;
  for (int j=0; j<LAB_SIZE; j++) {
    for (int i=0; i<LAB_SIZE; i++) {
      sides[j][i][0] = 0;
      sides[j][i][1] = 0;
      sides[j][i][2] = 0;
      sides[j][i][3] = 0;
      sides[j][i][4] = 0;
      if (j%2==1 && i%2==1) {
        labyrinthe[j][i] = '.';
        todig ++;
      } else
        labyrinthe[j][i] = '#';
    }
  }
  int gx = 1;
  int gy = 1;
  while (todig>0 ) {
    int oldgx = gx;
    int oldgy = gy;
    int alea = floor(random(0, 4)); // selon un tirage aleatoire
    if      (alea==0 && gx>1)          gx -= 2; // le fantome va a gauche
    else if (alea==1 && gy>1)          gy -= 2; // le fantome va en haut
    else if (alea==2 && gx<LAB_SIZE-2) gx += 2; // .. va a droite
    else if (alea==3 && gy<LAB_SIZE-2) gy += 2; // .. va en bas

    if (labyrinthe[gy][gx] == '.') {
      todig--;
      labyrinthe[gy][gx] = ' ';
      labyrinthe[(gy+oldgy)/2][(gx+oldgx)/2] = ' ';
    }
  }

  labyrinthe[0][1] = ' '; // entree

  for (int j=1; j<LAB_SIZE-1; j++) {
    for (int i=1; i<LAB_SIZE-1; i++) {
      if (labyrinthe[j][i]==' ') {
        if (labyrinthe[j-1][i]=='#' && labyrinthe[j+1][i]==' ' &&
          labyrinthe[j][i-1]=='#' && labyrinthe[j][i+1]=='#')
          sides[j-1][i][0] = 1;// c'est un bout de couloir vers le haut 
        if (labyrinthe[j-1][i]==' ' && labyrinthe[j+1][i]=='#' &&
          labyrinthe[j][i-1]=='#' && labyrinthe[j][i+1]=='#')
          sides[j+1][i][3] = 1;// c'est un bout de couloir vers le bas 
        if (labyrinthe[j-1][i]=='#' && labyrinthe[j+1][i]=='#' &&
          labyrinthe[j][i-1]==' ' && labyrinthe[j][i+1]=='#')
          sides[j][i+1][1] = 1;// c'est un bout de couloir vers la droite
        if (labyrinthe[j-1][i]=='#' && labyrinthe[j+1][i]=='#' &&
          labyrinthe[j][i-1]=='#' && labyrinthe[j][i+1]==' ')
          sides[j][i-1][2] = 1;// c'est un bout de couloir vers la gauche
      }
    }
  }
  
  // un affichage texte pour vous aider a visualiser le labyrinthe en 2D
  for (int j=0; j<LAB_SIZE; j++) {
    for (int i=0; i<LAB_SIZE; i++) {
      print(labyrinthe[j][i]);
    }
    println("");
  }
  
  textureMode(NORMAL);
  
  pyramide = pyramide();
  momie = momie();
  sable = sable();
  
  sarcophage1 = loadShape("WoodenSarkophagus.obj");
  sarcophage1.scale(8);
  sarcophage1.rotateX(-92.5);
  sarcophage1.translate(22.5, -2.5, 1.75);
  
  sarcophage2 = loadShape("WoodenSarkophagus.obj");
  sarcophage2.scale(8);
  sarcophage2.rotateX(-92.5);
  sarcophage2.rotateZ(PI/2);
  sarcophage2.translate(2.5, -22.5, 1.75);
  
  sarcophage3 = loadShape("WoodenSarkophagus.obj");
  sarcophage3.scale(8);
  sarcophage3.rotateX(-92.5);
  sarcophage3.rotateZ(PI/2);
  sarcophage3.rotateZ(PI/2);
  sarcophage3.translate(22.5, -42.5, 1.75);
  
  tresor = loadShape("Sphinx_Quiz.obj");
  tresor.scale(0.15);
  tresor.rotateX(-92.65);
  tresor.translate(475, 475, 302.4);
}

// Pour le mouvement du joueur
int posX = 1;
int posY = 1;
int dirX = 0;
int dirY = 1;
int vdirX = dirX;
int vdirY = dirY;
boolean animT = false;
boolean animR = false;
int anim = 20;

int niveau = 0;

// Pour le mouvement de la momie
int mX = 5;
int mY = 1;
int dX = -1;
int dY = 0;
int an = 20;
boolean anT=false;
int gauche = 3;
int droite = -3;

float hauteurCam = 30;

// Découverte de la carte
void decouverte(){
  if(dirX==0){
    for(int i=posY-1; i<posY+2; i++){
      for(int j=posX-1; j<posX+2; j++){
        if(i>=0 && j>=0 && i<LAB_SIZE && j<LAB_SIZE && sides[i][j][4]!=1){
          sides[i][j][4] = 1;
        }
      }
    }
  }else{
    for(int i=posY-1; i<posY+2; i++){
      for(int j=posX-1; j<posX+2; j++){
        if(i>=0 && j>=0 && i<LAB_SIZE && j<LAB_SIZE && sides[i][j][4]!=1){
          sides[i][j][4] = 1;
        }
      }
    }
  }
}

void reinitialiserMiniMap(){
  for (int i=0; i<LAB_SIZE; i++) {
    for (int j=0; j<LAB_SIZE; j++) {
      sides[i][j][4] = 0;
    }
  }
}
  
void draw(){
  translate(22.5, 22.5);
  background(198, 189, 255);
  
  // Passage au niveau 1
  if(posX==19 && posY==19 && niveau==0 && anim==0){
    niveau++;
    posX=1;
    posY=1;
    dirX = 0;
    dirY = 1;
    vdirX = dirX;
    vdirY = dirY;
    mX = 5;
    mY = 1;
    dX = -1;
    dY = 0;
    gauche = 3;
    droite = -3;
    hauteurCam=90.1+26;
    reinitialiserMiniMap();
  }
  
  // Passage au niveau 2
  if(posX==5 && posY==3 && niveau==1 && anim==0){
    niveau++;
    posX=1;
    posY=1;
    dirX = 0;
    dirY = 1;
    vdirX = dirX;
    vdirY = dirY;
    mX = 5;
    mY = 1;
    dX = -1;
    dY = 0;
    gauche = 3;
    droite = -3;
    hauteurCam=170.2+23;
    reinitialiserMiniMap();
  }
  
  // Passage au niveau 3
  if(posX==1 && posY==17 && niveau==2 && anim==0){
    niveau++;
    posX=1;
    posY=1;
    dirX = 0;
    dirY = 1;
    vdirX = dirX;
    vdirY = dirY;
    mX = 5;
    mY = 1;
    dX = -1;
    dY = 0;
    gauche = 3;
    droite = -3;
    hauteurCam=240.3+20;
    reinitialiserMiniMap();
  }
  
  // Passage au niveau 4 (dernier niveau)
  if(posX==19 && posY==3 && niveau==3 && anim==0){
    niveau++;
    posX=1;
    posY=1;
    dirX = 0;
    dirY = 1;
    vdirX = dirX;
    vdirY = dirY;
    hauteurCam=330.4;
    reinitialiserMiniMap();
  }
  
  // Caméra du joueur
  float d = (45-5*niveau)/2;
  if(animR){
    camera(d+52.5*niveau+(posX*(45-5*niveau)), d+52.5*niveau+(posY*(45-5*niveau)), hauteurCam, 
    d+52.5*niveau+(posX+(vdirX*anim+dirX*(20-anim))/20.0)*(45-5*niveau), d+52.5*niveau+(posY+(vdirY*anim+dirY*(20-anim))/20.0)*(45-5*niveau), hauteurCam+5*sin(anim*PI/20.0), 0, 0, -1);
  }else if(animT){
    camera(d+52.5*niveau+(posX-dirX*(anim/20.0))*(45-5*niveau), d+52.5*niveau+(posY-dirY*(anim/20.0))*(45-5*niveau), hauteurCam+2*sin(anim*PI/20.0), 
    d+52.5*niveau+(posX-dirX*(anim/20.0)+dirX)*(45-5*niveau), d+52.5*niveau+(posY-dirY*(anim/20.0)+dirY)*(45-5*niveau), hauteurCam+4*sin(anim*PI/20.0), 0, 0, -1);
  }else{
    camera(d+52.5*niveau+(posX*(45-5*niveau)), d+52.5*niveau+(posY*(45-5*niveau)), hauteurCam, 
    d+52.5*niveau+(posX+dirX)*(45-5*niveau), d+52.5*niveau+(posY+dirY)*(45-5*niveau), hauteurCam, 0, 0, -1);
  }
  float fov = PI/3.0;
  float cameraZ = (height/2.0) / tan(fov/2.0);
  perspective(fov, float(width)/float(height), 1, cameraZ*10.0);
  
  // Animation pour les déplacements du joueur
  if(anim > 0){
    anim-=2;
  }
  if(anim < 0){
    anim+=2;
  }
  
  // Animation pour les déplacements de la momie
  if(an>0){
    an--;
  }
  
  // Eclairage intérieur et extérieur
  if(posX>=0 && posY>=0 && posX<LAB_SIZE && posY<LAB_SIZE){
    lightFalloff(0.0, 0.01, 0.0001);
  }else{
    lightFalloff(1.0, 0.00005, 0.0);
  }
  pointLight(255, 255, 255, 52.5*niveau+d+(posX*(45-5*niveau)), 52.5*niveau+d+(posY*(45-5*niveau)), hauteurCam);
  
  // Plaçage de la momie
  push();
  if(anT){
    translate((mX-dX*(an/20.0))*45, (mY-dY*(an/20.0))*45, 0);
  }else{
    translate(45*mX, 45*mY, 0);
  }
  // Momie qui tourne à droite
  for(int i=0; i<droite; i++){
    rotateZ(PI/2);
    translate(0,-45,0);
  }
  // Momie qui tourne à gauche
  for(int i=0; i<gauche; i++){
    rotateZ(-PI/2);
    translate(-45,0,0);
  }
  shape(momie);
  pop();

  shape(pyramide);
  
  // On comble l'entrée pour les niveaux 1,2,3,4 et on la laisse pour le niveau 0
  if(niveau==0){
    labyrinthe[0][1] = '.';
  }else{
    labyrinthe[0][1] = '#';
  }
  
  // Dernier niveau avec le trésor
  if(niveau==4){
    labyrinthe = dernierEtage();
  }
  
  shape(sable);
  shape(tresor);
  
  // Sarcophage (= téléporteur) du niveau 0
  push();
  translate(855, 900, 0);
  shape(sarcophage1);
  pop();
  
  // Sarcophage (= téléporteur) du niveau 1
  push();
  translate(255, 215, 90.1);
  shape(sarcophage2);
  pop();
  
  // Sarcophage (= téléporteur) du niveau 2
  push();
  translate(135, 747.5, 170.2);
  shape(sarcophage3);
  pop();
  
  // Sarcophage (= téléporteur) du niveau 3
  push();
  translate(720, 275, 240.3);
  shape(sarcophage1);
  pop();
  
  noLights();
  
  // Découverte de la carte
  decouverte();
  
  // Mini map
  camera(width/2.0, height/2.0, (height/2.0) / tan(PI*30.0 / 180.0), width/2.0, height/2.0, 0, 0, 1, 0);
  perspective();
  for(int i=0; i<LAB_SIZE; i++){
    for(int j=0; j<LAB_SIZE; j++){
      if(sides[j][i][4]==1){
        if(labyrinthe[j][i] == '#'){
          fill(i*22.5, j*22.5, 255-i*11.25+j*11.25);
          push();
          translate(25+i*12.5, 25+j*12.5, 5);
          box(12.5);
          pop();
        }else{
          fill(80);
          push();
          noStroke();
          translate(20+i*12.5, 20+j*12.5);
          square(0, 0, 12.5);
          pop();
        }
      }
    }
  }
  
  // Sphère verte dans la mini map.
  push();
  noStroke();
  fill(0, 255, 0);
  translate(25+posX*12.5, 25+posY*12.5);
  sphere(5);
  pop();
}

void deplaceMomie(){
  if(mX+dX>=0 && mX+dX<LAB_SIZE && mY+dY>=0 && mY+dY<LAB_SIZE && (mX+dX!=posX || mY+dY!=posY) && labyrinthe[mY+dY][mX+dX]!='#' && an==0){
    mX+=dX;
    mY+=dY;
    anT=true;
    an=20;
  }else if(an==0){
    boolean dirTourne = random(0, 1)>=0.5;
    anT=false;
    //Tourne à gauche
    if(dirTourne){
      int temp = dX;
      dX = dY;
      dY = -temp;
      gauche++;
      droite--;
    // Tourne à droite
    }else{
      int temp = dX;
      dX = -dY;
      dY = temp;
      droite++;
      gauche--;
    }
  }
}

void keyPressed(){
  // Flèche du haut
  if(anim==0 && keyCode == 38 && (posX+dirX<-3 || (posX+dirX==1 && posY+dirY<0) || posX+dirX>23 || posY+dirY<-3 || posY+dirY>23 || 
  (posY+dirY>=0 && posY+dirY<LAB_SIZE && posX+dirX>=0 && posX+dirX<LAB_SIZE && labyrinthe[posY+dirY][posX+dirX] != '#'))){
    if((niveau==0 && (posX+dirX!=mX || posY+dirY!=mY)) || (niveau==4 && (posX+dirX!=10 || posY+dirY!=9 && posY+dirY!=10)) || (niveau!=0&&niveau!=4)){
      anim = 20;
      posX += dirX;
      posY += dirY;
      animT = true;
      animR = false;
    }
  }
  
  // Flèche du bas
  if(anim==0 && keyCode == 40 && (posX-dirX<-3 || (posX-dirX==1 && posY-dirY<0) || posX-dirX>23 || posY-dirY<-3 || posY-dirY>23 || 
  (posY-dirY>=0 && posY-dirY<LAB_SIZE && posX-dirX>=0 && posX-dirX<LAB_SIZE && labyrinthe[posY-dirY][posX-dirX] != '#'))){
    if((niveau==0 && (posX-dirX!=mX || posY-dirY!=mY)) || (niveau==4 && (posX-dirX!=10 || posY-dirY!=9 && posY-dirY!=10)) || (niveau!=0&&niveau!=4)){
      anim = -20;
      posX -= dirX;
      posY -= dirY;
      animT = true;
      animR = false;
    }
  }
  
  // Flèche vers la gauche
  if(anim==0 && keyCode == 37){
    anim = 20;
    vdirX = dirX;
    vdirY = dirY;
    dirX = vdirY;
    dirY = -vdirX;
    animT = false;
    animR = true;
  }
  
  // Flèche vers la droite
  if(anim==0 && keyCode == 39){
    anim = 20;
    vdirX = dirX;
    vdirY = dirY;
    dirX = -vdirY;
    dirY = vdirX;
    animT = false;
    animR = true;
  }
  
  deplaceMomie();
}
