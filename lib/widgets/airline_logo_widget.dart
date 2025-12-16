import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../utils/airline_logos.dart';

class AirlineLogoWidget extends StatelessWidget {
  final String airline;
  final double size;
  final bool showCode;
  final bool showName;
  final bool useNetworkImage;
  
  const AirlineLogoWidget({
    super.key,
    required this.airline,
    this.size = 40,
    this.showCode = true,
    this.showName = false,
    this.useNetworkImage = true,
  });
  
  @override
  Widget build(BuildContext context) {
    final airlineCode = AirlineLogos.getAirlineCode(airline);
    final airlineName = AirlineLogos.getAirlineName(airline);
    final hasValidCode = airlineCode != 'XX';
    
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Container(
          width: size,
          height: size,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(size * 0.2),
            border: Border.all(
              color: Colors.grey.shade300,
              width: 1,
            ),
            color: Colors.white,
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.1),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(size * 0.2),
            child: useNetworkImage && hasValidCode
                ? _buildNetworkLogo(airlineCode)
                : _buildPlaceholder(airlineCode, airlineName),
          ),
        ),
        
        if (showCode && hasValidCode) ...[
          const SizedBox(height: 4),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
            decoration: BoxDecoration(
              color: AirlineLogos.getAirlineColor(airlineCode).withOpacity(0.1),
              borderRadius: BorderRadius.circular(4),
            ),
            child: Text(
              airlineCode,
              style: TextStyle(
                fontSize: size * 0.18,
                fontWeight: FontWeight.bold,
                color: AirlineLogos.getAirlineColor(airlineCode),
              ),
            ),
          ),
        ],
        
        if (showName) ...[
          const SizedBox(height: 6),
          SizedBox(
            width: size * 1.8,
            child: Text(
              airlineName,
              style: TextStyle(
                fontSize: size * 0.18,
                fontWeight: FontWeight.w500,
                color: Colors.grey.shade700,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ),
        ],
      ],
    );
  }
  
  Widget _buildNetworkLogo(String code) {
    return CachedNetworkImage(
      imageUrl: AirlineLogos.getLogoUrl(code),
      width: size,
      height: size,
      fit: BoxFit.contain,
      placeholder: (context, url) => _buildPlaceholder(code, AirlineLogos.getAirlineName(code)),
      errorWidget: (context, url, error) {
        return _buildPlaceholder(code, AirlineLogos.getAirlineName(code));
      },
    );
  }
  
  Widget _buildPlaceholder(String code, String name) {
    final displayText = code != 'XX' 
        ? code 
        : name.split(' ').map((w) => w[0]).take(2).join().toUpperCase();
    
    final color = AirlineLogos.getAirlineColor(code);
    
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            color.withOpacity(0.8),
            color.withOpacity(0.5),
          ],
        ),
      ),
      child: Center(
        child: Text(
          displayText,
          style: TextStyle(
            fontSize: size * 0.35,
            fontWeight: FontWeight.bold,
            color: Colors.white,
            shadows: [
              Shadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 2,
                offset: const Offset(1, 1),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
