import 'package:icon_assessment/features/uprooting/domain/repositories/uprooting_repository.dart';



/// use case is a class responsible for encapsulating a specific piece of business logic or 
/// a particular operation that your application needs to perform.
/// It acts as a bridge between the presentation
/// layer and the data layer.
class UprootingUseCase {
	  
   final UprootingRepository uprootingRepository;
   UprootingUseCase(this.uprootingRepository);
}