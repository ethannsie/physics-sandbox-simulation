class Atom extends Particle{
  ArrayList<Particle> particleList;
  int index;
  
  Atom(Particle p1, Particle p2){
    particleList = new ArrayList<Particle>();
    particleList.add(p1);
    particleList.add(p2);
    charge = p1.charge + p2.charge;
    mass = p1.mass + p2.mass;
    velocity.mult(0);
    joined = false;
    particles.add(this);
  }
  Atom(Particle p, Atom atom){
    
    joined = false;
    particleList = new ArrayList<Particle>();
   particleList.add(p);
   for(int i = 0; i<atom.particleList.size();i++){
    particleList.add(atom.particleList.get(i)); 
   }
   charge = atom.charge + p.charge;
   mass = p.mass + atom.mass; 
    velocity.mult(0);
    
    particles.add(this);
  }
  Atom(Atom a1, Atom a2){
   particleList = new ArrayList<Particle>();
   for(int i = 0; i<a1.particleList.size();i++){
    particleList.add(a1.particleList.get(i)); 
   }
   for(int i = 0; i<a2.particleList.size();i++){
    particleList.add(a2.particleList.get(i));
   }
   charge = a1.charge + a2.charge; 
   mass = a1.mass + a2.mass;
   
    velocity.mult(0);
    
    joined = false;
    particles.add(this);
  }
  void display(){
   for(int i = 0; i<particleList.size();i++){
    particleList.get(i).position.x = particleList.get(0).position.x + particleList.get(i).deltaX;
    particleList.get(i).position.y = particleList.get(0).position.y + particleList.get(i).deltaY;
   
    particleList.get(i).display();
 }
 stroke(0);
   text(charge, position.x + size/2, position.y);
  
  }
  void run(){
   super.run();
   
    // for(int i = 0; i<particleList.size();i++){
      particleList.get(0).run(); 
    // }
   
  }
}
