import socket
import platform
import sys
import logging

logger = logging.getLogger(__name__)

def get_system_info():
    """Retrieve basic system information."""
    logger.info("Retrieving system information")
    
    try:
        hostname = socket.gethostname()
        # Fallback if host IP cannot be resolved easily
        try:
            ip_address = socket.gethostbyname(hostname)
        except socket.error:
            ip_address = "Unable to resolve"
            
        return {
            "hostname": hostname,
            "ip_address": ip_address,
            "os": f"{platform.system()} {platform.release()}",
            "python_version": sys.version.split()[0]
        }
    except Exception as e:
        logger.error(f"Error retrieving system info: {e}")
        return {
            "hostname": "Unknown",
            "ip_address": "Unknown",
            "os": "Unknown",
            "python_version": "Unknown"
        }
