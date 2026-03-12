float da = PI/25;

PShape buste(){
  float f = 0.05;
  
  PShape buste = createShape();
  buste.beginShape(QUAD_STRIP);
  buste.noStroke();
  buste.translate(22.5, 22.5, 22.5);
  for(int z=0; z<3; z++){
    for (int i=-275; i<=175; i++){
      float a = i/50.0*2*PI;
      for (int j=50; j<=85; j++){
        buste.fill(255*noise(i*0.1, j*0.1), 255*noise(i*0.1, j*0.1), noise(i*0.1, j*0.1));
        float b = j/50.0*2*PI;
        float alt = (1.9+cos(2))*f;

        float RGrand = (50+z+40*cos(i*PI/500))*f;
        float RPetit = (40+z+30*cos(i*PI/500))*f;
        float R2 = RGrand+cos(b)*2*f + noise(i*0.1, j*0.1)*20*f;
        float R3 = RPetit*sin(b)+noise(i*0.1, j*0.1)*20*f;
        buste.vertex(R2*cos(a), R2*sin(a), R3+alt*i);
      
        RGrand = (50+z+40*cos((i+1)*PI/500))*f;
        RPetit = (40+z+30*cos((i+1)*PI/500))*f;
        R2 = RGrand+cos(b)*f + noise(i*0.1, j*0.1)*20*f;
        R3 = RPetit*sin(b) + noise(i*0.1, j*0.1)*20*f;
        buste.vertex(R2*cos(a+da), R2*sin(a+da), R3+alt*(i+1));
      }
    }  
  }
  buste.endShape();
  return buste;
}


PShape tete(){
  float f = 0.02;
  PShape tete = createShape();
  tete.beginShape(QUAD_STRIP);
  tete.noStroke();
  tete.translate(22.5, 22.5, 40);
  for(int z=0; z<3; z++){
    for (int i=-250; i<=250; i++){
      float a = i/50.0*2*PI;
      for (int j=-50; j<=50; j++){
        tete.fill(255*noise(i*0.1, j*0.1), 255*noise(i*0.1, j*0.1), noise(i*0.1, j*0.1));
        float b = j/50.0*2*PI;
        float alt = (1.5+cos(2))*f;

        float RGrand = (200+z+40*cos(i*PI/300))*f;
        float RPetit = (40+z+30*cos(i*PI/500))*f;
        float R2 = RGrand+cos(b)*2*f + noise(i*0.1, j*0.1)*20*f;
        float R3 = RPetit*sin(b) + noise(i*0.1, j*0.1)*20*f;
        tete.vertex(R2*cos(a), R2*sin(a), R3+alt*i);
      
        RGrand = (200+z+40*cos((i+1)*PI/300))*f;
        RPetit = (40+z+30*cos((i+1)*PI/500))*f;
        R2 = RGrand+cos(b)*f + noise(i*0.1, j*0.1)*20*f;
        R3 = RPetit*sin(b) + noise(i*0.1, j*0.1)*20*f;
        tete.vertex(R2*cos(a+da), R2*sin(a+da), R3+alt*(i+1));
      }
    }
  }
  tete.endShape();
  return tete;
}


PShape brasGauche(){
  float f = 0.04;
  PShape brasGauche = createShape();
  brasGauche.beginShape(QUAD_STRIP);
  brasGauche.rotateX(-92.5);
  brasGauche.rotateZ(PI/16);
  brasGauche.noStroke();
  brasGauche.translate(26.5, 12.5, 33);
  for(int z=0; z<3; z++){
    for(int i=-100; i<=100; i++){
      float a = i/50.0*2*PI;
      for (int j=-50; j<=50; j++){
        brasGauche.fill(255*noise(i*0.1, j*0.1), 255*noise(i*0.1, j*0.1), noise(i*0.1, j*0.1));
        float b = j/50.0*2*PI;
        float alt = (1.5+cos(2))*f;

        float RGrand = (z+20*cos(i*PI/1000))*f;
        float RPetit = (z+40+30*cos(i*PI/500))*f;
        float R2 = RGrand+cos(b)*2*f + noise(i*0.1, j*0.1)*20*f;
        float R3 = RPetit*sin(b) + noise(i*0.1, j*0.1)*20*f;
        brasGauche.vertex(R2*cos(a), R2*sin(a), R3+alt*i);
      
        RGrand = (z+20*cos((i+1)*PI/1000))*f;
        RPetit = (z+40+30*cos((i+1)*PI/500))*f;
        R2 = RGrand+cos(b)*f + noise(i*0.1, j*0.1)*20*f;
        R3 = RPetit*sin(b) + noise(i*0.1, j*0.1)*20*f;
        brasGauche.vertex(R2*cos(a+da), R2*sin(a+da), R3+alt*(i+1));
      }
    }
    for(int i=-200; i<=170; i++){
      float a = i/50.0*2*PI;
      for(int j=-50; j<=50; j++){
        brasGauche.fill(255*noise(i*0.1, j*0.1), 255*noise(i*0.1, j*0.1), noise(i*0.1, j*0.1));
        float b = j/50.0*2*PI;
        float alt = (1.12+cos(2))*f;

        float RGrand = (z+30*cos(i*PI/1000))*f;
        float RPetit = (z+30*cos(i*PI/500))*f;
        float R2 = RGrand+cos(b)*2*f + noise(i*0.1, j*0.1)*20*f;
        float R3 = RPetit*sin(b) + noise(i*0.1, j*0.1)*20*f;
        brasGauche.vertex(R2*cos(a), R2*sin(a)-(5*f), R3+alt*i);
      
        RGrand = (z+30*cos((i+1)*PI/1000))*f;
        RPetit = (z+30*cos((i+1)*PI/500))*f;
        R2 = RGrand+cos(b)*f + noise(i*0.1, j*0.1)*20*f;
        R3 = RPetit*sin(b) + noise(i*0.1, j*0.1)*20*f;
        brasGauche.vertex(R2*cos(a+da), R2*sin(a+da)-(5*f), R3+alt*(i+1));
      }
    }
  }
  brasGauche.endShape();
  return brasGauche;
}


PShape brasDroit(){
  float f = 0.04;
  PShape brasDroit = createShape();
  brasDroit.beginShape(QUAD_STRIP);
  brasDroit.rotateX(-92.5);
  brasDroit.rotateZ(-PI/16);
  brasDroit.noStroke();
  brasDroit.translate(18.5, 12.5, 33);
  for(int z=0; z<3; z++){
    for(int i=-100; i<=100; i++){
      float a = i/50.0*2*PI;
      for (int j=-50; j<=50; j++){
        brasDroit.fill(255*noise(i*0.1, j*0.1), 255*noise(i*0.1, j*0.1), noise(i*0.1, j*0.1));
        float b = j/50.0*2*PI;
        float alt = (1.5+cos(2))*f;

        float RGrand = (z+20*cos(i*PI/1000))*f;
        float RPetit = (z+40+30*cos(i*PI/500))*f;
        float R2 = RGrand+cos(b)*2*f + noise(i*0.1, j*0.1)*20*f;
        float R3 = RPetit*sin(b) + noise(i*0.1, j*0.1)*20*f;
        brasDroit.vertex(R2*cos(a), R2*sin(a), R3+alt*i);
      
        RGrand = (z+20*cos((i+1)*PI/1000))*f;
        RPetit = (z+40+30*cos((i+1)*PI/500))*f;
        R2 = RGrand+cos(b)*f + noise(i*0.1, j*0.1)*20*f;
        R3 = RPetit*sin(b) + noise(i*0.1, j*0.1)*20*f;
        brasDroit.vertex(R2*cos(a+da), R2*sin(a+da), R3+alt*(i+1));
      }
    }
 
    for(int i=-200; i<=170; i++){
      float a = i/50.0*2*PI;
      for(int j=-50; j<=50; j++){
        brasDroit.fill(255*noise(i*0.1, j*0.1), 255*noise(i*0.1, j*0.1), noise(i*0.1, j*0.1));
        float b = j/50.0*2*PI;
        float alt = (1.12+cos(2))*f;

        float RGrand = (z+30*cos(i*PI/1000))*f;
        float RPetit = (z+30*cos(i*PI/500))*f;
        float R2 = RGrand+cos(b)*2*f + noise(i*0.1, j*0.1)*20*f;
        float R3 = RPetit*sin(b) + noise(i*0.1, j*0.1)*20*f;
        brasDroit.vertex(R2*cos(a), R2*sin(a)-(5*f), R3+alt*i);
      
        RGrand = (z+30*cos((i+1)*PI/1000))*f;
        RPetit = (z+30*cos((i+1)*PI/500))*f;
        R2 = RGrand+cos(b)*f + noise(i*0.1, j*0.1)*20*f;
        R3 = RPetit*sin(b) + noise(i*0.1, j*0.1)*20*f;
        brasDroit.vertex(R2*cos(a+da), R2*sin(a+da)-(5*f), R3+alt*(i+1));
      }
    }
  }
  brasDroit.endShape();
  return brasDroit;
}


PShape oeilDroit(){
  push();
  noStroke();
  fill(255);
  PShape oeilDroit = createShape(SPHERE, 2);
  oeilDroit.translate(21, 19.7, 40.8);
  pop();
  return oeilDroit;
}

PShape pupilleDroite(){
  push();
  noStroke();
  fill(0);
  PShape pupilleDroite = createShape(SPHERE, 1);
  pupilleDroite.translate(20.75, 18.7, 40.8);
  pop();
  return pupilleDroite;
}

PShape oeilGauche(){
  push();
  noStroke();
  fill(255);
  PShape oeilGauche = createShape(SPHERE, 2);
  oeilGauche.translate(23.5, 19.4, 40.8);
  pop();
  return oeilGauche;
}

PShape pupilleGauche(){
  push();
  noStroke();
  fill(0);
  PShape pupilleGauche = createShape(SPHERE, 1);
  pupilleGauche.translate(23.75, 18.4, 40.8);
  pop();
  return pupilleGauche;
}


PShape momie(){
  PShape p = createShape(GROUP);
  p.addChild(buste());
  p.addChild(tete());
  p.addChild(brasDroit());
  p.addChild(brasGauche());
  p.addChild(oeilGauche());
  p.addChild(pupilleGauche());
  p.addChild(oeilDroit());
  p.addChild(pupilleDroite());
  p.rotateZ(PI/2);
  p.rotateZ(PI/2);
  p.translate(45,45,0);
  return p;
}
