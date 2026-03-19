package
{
   import flash.display.MovieClip;
   import flash.text.TextField;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1920")]
   public dynamic class EmployeeContainer extends MovieClip
   {
      
      public var mc_avatar:AvatarContainer;
      
      public var tf_name:TextField;
      
      public var mc_frame:PlayerPortrait;
      
      public var tf_happiness:TextField;
      
      public var mc_happiness:Happiness;
      
      public function EmployeeContainer()
      {
         super();
      }
   }
}

