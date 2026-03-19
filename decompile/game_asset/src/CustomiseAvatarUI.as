package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1095")]
   public dynamic class CustomiseAvatarUI extends MovieClip
   {
      
      public var mc_hair:HairColorPanel;
      
      public var rotateRightButton:RotateModel;
      
      public var mc_ok:ButtonDone;
      
      public var avatarPanel:MovieClip;
      
      public var mc_employee:UserNameContainer;
      
      public var mc_photo:ButtonPhoto;
      
      public var mc_skin:SkinColorPanel;
      
      public var mc_default:ButtonDefaultCloth;
      
      public var rotateLeftButton:RotateModel;
      
      public var mc_employeeOutfitBanner:AvatarCustomizationBanner;
      
      public function CustomiseAvatarUI()
      {
         super();
      }
   }
}

