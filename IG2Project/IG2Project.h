#ifndef __IG2PROJECT_H__
#define __IG2PROJECT_H__

#include <OgreApplicationContext.h>
#include <OgreSceneManager.h>
#include <OgreRTShaderSystem.h>       
#include <OgreSceneNode.h>
#include <OgreTrays.h>
#include <OgreCameraMan.h>
#include <OgreEntity.h>
#include <OgreInput.h>
#include <OgreMeshManager.h>
#include <sstream>
#include <iostream>
#include <string>
#include "Ogre.h"
#include <OgreWindowEventUtilities.h>
#include <SDL_keycode.h>
#include "Maze.h"
#include "Hero.h"
#include "Villano.h"
#include <deque>

class Bomb;


class IG2Project : public OgreBites::ApplicationContext, OgreBites::InputListener {

public:
    explicit IG2Project() : OgreBites::ApplicationContext("IG2Project") {};
    virtual ~IG2Project() {};

    Quaternion getQuaternionForNewDirection() const;

    void showCurrentInfo();

private:
    void setup_game_scene();
    void spawnBomb();

protected:
    virtual void frameRendered(const Ogre::FrameEvent& evt);
    virtual bool keyPressed(const OgreBites::KeyboardEvent& evt);
    virtual void setup();
    virtual void shutdown();
    virtual void setupScene();

    Vector3 nextDir;


    Ogre::SceneNode* mSinbadNode = nullptr;

    Ogre::SceneManager* mSM = nullptr;
    OgreBites::TrayManager* mTrayMgr = nullptr;

    Ogre::Light* light = nullptr;
    Ogre::SceneNode* mLightParent = nullptr;
    Ogre::SceneNode* mLightNode = nullptr;

    Ogre::SceneNode* mCamNode = nullptr;
    OgreBites::CameraMan* mCamMgr = nullptr;

    Maze* mMaze = nullptr;
    Hero* mHero = nullptr;
    Villano* mVillano = nullptr;
    Bomb* mBomb = nullptr;

    deque<Bomb*> notActivatedBombs;
    deque<Bomb*> activatedBombs;

    Ogre::SceneNode* floorNode = nullptr;
    // Esfera independiente de la introduccion para el shader de Lambert.
    Ogre::SceneNode* mIntroSphereNode = nullptr;
    Ogre::Entity* mIntroSphereEntity = nullptr;
    bool shaderFloor = true;
    bool shaderSky = true;

    OgreBites::TextBox* mTextbox = nullptr;
    Ogre::SceneNode* mHeroLightNode = nullptr;


    bool in_game = false;
    bool villanoAlive = true;

    float collisionCooldown = 0.0f;
};

#endif
