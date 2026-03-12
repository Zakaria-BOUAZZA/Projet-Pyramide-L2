PShape sable(){
  PImage sol = loadImage("Sable.jpg");
  texture(sol);
  PShape sable = createShape();
  sable.beginShape(QUADS);
  sable.texture(sol);
  sable.noStroke();
  for(int i=0; i<123; i++){
    for(int j=0; j<123; j++){
      if((i>=31 && i<=33 && j>=33 && j<=36) || i<=30 || i>=93 || j<=30 || j>=93){
        float z1 = noise(j*0.1, i*0.1)*30;
        float z2 = noise((j+1)*0.1, i*0.1)*30;
        float z3 = noise((j+1)*0.1, (i+1)*0.1)*30;
        float z4 = noise(j*0.1, (i+1)*0.1)*30;
        // Pour ces 3 if, on règle le niveau du sable à l'entrée de la pyramide.
        if(i==31 && j>=33 && j<=36){
          z3 = noise((j+1)*0.1, (i+1)*0.1)*30-5;
          z4 = noise(j*0.1, (i+1)*0.1)*30-5;
        }
        if(i==32 && j>=33 && j<=36){
          z1 = noise(j*0.1, i*0.1)*30-10;
          z2 = noise((j+1)*0.1, i*0.1)*30-10;
          z3 = noise((j+1-1)*0.1, (i+1-1)*0.1)*30-10;
          z4 = noise((j-1)*0.1, (i+1-1)*0.1)*30-10;
        }
        if(i==33 && j>=33 && j<=36){
          z1 = noise(j*0.1, i*0.1)*30-16;
          z2 = noise((j+1)*0.1, i*0.1)*30-16;
          z3 = noise((j+1-1)*0.1, (i+1-1)*0.1)*30-16;
          z4 = noise((j-1)*0.1, (i+1-1)*0.1)*30-16;
        }
        sable.vertex(-450+15*j, -450+15*i, z1-10, 0, 0);
        sable.vertex(-450+15*j+15, -450+15*i, z2-10, 1, 0);
        sable.vertex(-450+15*j+15, -450+15*i+15, z3-10, 1, 1);
        sable.vertex(-450+15*j, -450+15*i+15, z4-10, 0, 1);
      }
    }
  }
  sable.endShape();
  return sable;
}
