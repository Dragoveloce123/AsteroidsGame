Spaceship ship;
Star[] stars;
ArrayList<Asteroid> rocks;

void setup() {
  size(600, 600);

  ship = new Spaceship();

  stars = new Star[100];
  for (int i = 0; i < stars.length; i++) {
    stars[i] = new Star();
  }

  rocks = new ArrayList<Asteroid>();
  for (int i = 0; i < 8; i++) {
    rocks.add(new Asteroid());
  }
}

void draw() {
  background(0);

  for (int i = 0; i < stars.length; i++) {
    stars[i].show();
  }

  for (int i = 0; i < rocks.size(); i++) {
    Asteroid a = rocks.get(i);
    float d = dist((float)ship.getX(), (float)ship.getY(),
                   (float)a.getX(), (float)a.getY());
    if (d < 20) {
      rocks.remove(i);
      i--;
    } else {
      a.move();
      a.show();
    }
  }

  ship.show();
  ship.move();
}

void keyPressed() {
  if (keyCode == LEFT) {
    ship.turn(-5);
  }

  if (keyCode == RIGHT) {
    ship.turn(5);
  }

  if (keyCode == UP) {
    ship.accelerate(0.2);
  }

  if (key == ' ') {
    ship.hyperspace();
  }
}
