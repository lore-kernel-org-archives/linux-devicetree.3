Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=44.202.169.39
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796844314;
	b=e8SiskGPxkJ6nW5i5uhXEQ2Bv1//J9501tGO9RKC3TKAjWjJtoBtIBBSMtG5CTXloK0G
	 9mSE38RlgLNob5XQZeG+Ve71ZNgjO9lj7nBjq22ywjREy4b571njoNVRSQ5Jt77ByaCD9
	 YWn7j68CqRWg9PTja9ZVkzxr5enr8D4kTvVu9hrtvir2YXJTdcEWtzrtEGCrFotuLXhSg
	 uaXX1YkVhLhH4Uwgq6AYbJT6VmM/3XCFd1qPrEacwC6MdRfbHc8tWOpUFa1f7zC+gSzml
	 4rtUtTX8pLRLEAASX2Rjti1ntrkPq/1+FIxNmfoqYUXMxYKPOl0kyjCIg6Dh+pdSzuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796844314;
	h=DMARC-Filter:Received:Received:X-Authority-Analysis:DKIM-Signature:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:X-AntiAbuse:X-AntiAbuse:
	 X-AntiAbuse:X-AntiAbuse:X-AntiAbuse:X-BWhitelist:X-Source-IP:
	 X-Source-L:X-Exim-ID:X-Source:X-Source-Args:X-Source-Dir:
	 X-Source-Sender:X-Source-Auth:X-Email-Count:X-Org:X-Source-Cap:
	 X-Local-Domain:X-CMAE-Envelope;
	bh=N/Tzhl8Idp20XXvnjHeKbkhPCgjLHDOWf9DfhN9xKn0=;
	b=RhU7IpBqYjI+2ALeyZqZCmXS55q/3K3fuTP9SG3E/zjejfTZDZd6WvAwbwh4r0JDgg4y
	 93Z08IvarS5HcXyIiylryjXuPr0FBhD2xr4pZuEbWWHrwi+f4J/ewdsYCDJ21VdJBhng5
	 ZIUcopSnxAmkcrp7uLFEzlLMacO6M8o/i79fV6xIebcJG32mjFgcbuG1l0Freem8lukCH
	 CyyM0klRclMtiPZLGcebT4X+inXkl4LrKDDUg1ImhiONeVXTpWOnaoyfqrLQS50vV3lbu
	 Bn9/ohOzPqXa02Dzc3UonY+A/aXhNyoIWcuOpEVZHHjuzxEsZaVioh84K/Po1IuZEZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=roeck-us.net;
	spf=fail smtp.mailfrom=roeck-us.net;
	dkim=pass header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=gVc6xwHI;
	arc=none smtp.remote-ip=44.202.169.39
Received: from omta040.useast.a.cloudfilter.net (omta040.useast.a.cloudfilter.net [44.202.169.39])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8540A606A684
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 19:25:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8540A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=roeck-us.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=roeck-us.net header.i=@roeck-us.net header.a=rsa-sha256 header.s=default header.b=gVc6xwHI
Received: from eig-obgw-5003b.ext.cloudfilter.net ([10.0.29.155])
	by cmsmtp with ESMTPS
	id bMBUxnm3QOOJnbNHsxM008; Wed, 09 Dec 2026 19:25:12 +0000
Received: from 162-215-252-36.unifiedlayer.com ([208.91.199.152])
	by cmsmtp with ESMTPS
	id bNHsxoyXChDA5bNHsxWdR3; Wed, 09 Dec 2026 19:25:12 +0000
X-Authority-Analysis: v=2.4 cv=DLaP4zNb c=1 sm=1 tr=0 ts=6b19ab18
 a=QNED+QcLUkoL9qulTODnwA==:117 a=2cfIYNtKkjgZNaOwnGXpGw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=M0FbrtG7MMAA:10 a=KtC3Zy30AAAA:8
 a=KWUQOEbCtF-IM2kMCzAA:9 a=CjuIK1q_8ugA:10 a=ZiCp3jveahJobFVY1DVN:22
 a=KPbNTLLc3YvdawN95zVk:22
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=roeck-us.net; s=default; h=In-Reply-To:Content-Type:MIME-Version:References
	:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:Content-Transfer-Encoding
	:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
	Resent-To:Resent-Cc:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:
	List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=N/Tzhl8Idp20XXvnjHeKbkhPCgjLHDOWf9DfhN9xKn0=; b=gVc6xwHIoEs255+yPRPtRK/gSc
	LFipqF2y62WUH1ikGmIWBC0kO/NggMuoKQNl4bIk27teh5NSRqkToKcTtVR9vlvRcsiX/Cnd/HFma
	oy6c7o4jBsGQKXNdPwZpTqVswK4jh/VPUJcjYXgHt+8UHxqD1etw8/rSd8Qy+f2z0cDIOpnyzr9Qw
	HMzhknvm/ieEimN4+nGYqErNfIYIiJM8BXGQ93Vd45ajem+xcmZtzak7qz5xRHPyh4HeuMMX2f1Pg
	g8Dbs4k95LiQhYKLLD2IxfhUWe65TBepxMQOYD63kHU6i0FF/sRBqpb0CahJ1XaepGpLtooS004a7
	+YEt6YTA==;
Received: from 108-223-40-66.lightspeed.sntcca.sbcglobal.net ([108.223.40.66]:56664 helo=server.roeck-us.net)
	by bh-25.webhostbox.net with esmtpsa  (TLS1.2) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.100.3)
	(envelope-from <linux@roeck-us.net>)
	id 1xbNHr-00000000tib-2gtv;
	Thu, 10 Dec 2026 00:55:11 +0530
Date: Wed, 9 Dec 2026 11:25:10 -0800
From: Guenter Roeck <linux@roeck-us.net>
To: wenswang@yeah.net
Cc: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
	vjardin@free.fr, carl.lee@amd.com, ythsu0511@gmail.com,
	linux-hwmon@vger.kernel.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 2/2] hwmon: (pmbus/mpq8785) Add support for MPQ8746
Message-ID: <a2c74d74-c198-46d1-8da9-7e99f8095aeb@roeck-us.net>
References: <20261209033521.1481417-1-wenswang@yeah.net>
 <20261209033636.1481658-1-wenswang@yeah.net>
 <20261209033636.1481658-2-wenswang@yeah.net>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261209033636.1481658-2-wenswang@yeah.net>
X-AntiAbuse: This header was added to track abuse, please include it with any abuse report
X-AntiAbuse: Primary Hostname - bh-25.webhostbox.net
X-AntiAbuse: Original Domain - vger.kernel.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - roeck-us.net
X-BWhitelist: no
X-Source-IP: 108.223.40.66
X-Source-L: No
X-Exim-ID: 1xbNHr-00000000tib-2gtv
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Source-Sender: 108-223-40-66.lightspeed.sntcca.sbcglobal.net (server.roeck-us.net) [108.223.40.66]:56664
X-Source-Auth: guenter@roeck-us.net
X-Email-Count: 17
X-Org: HG=direseller_whb_net_legacy;ORG=directi;
X-Source-Cap: cm9lY2s7YWN0aXZzdG07YmgtMjUud2ViaG9zdGJveC5uZXQ=
X-Local-Domain: yes
X-CMAE-Envelope: MS4xfDJfUDHhjRKE3+iwvI5Ty1yUcKpgWOSwNhfNksOhsisMbhNU6e0FvVbJGr4ctBx101VJoXGRgSgcdcAWc6PgeazEFrz6USi3ueL4mg3Cw4Hpt/0DCOew
 XeAP8/E552upsAU57it+3pz7CARvlgzB0xI2uaumfZUx9Z/c/ZjJKNwaJyz+brjrmdawcv7trcP+6/9txrsYAtnNUPCCKwCSDjUSy+ZERQ0Y/wlyG09nDLU7

On Wed, Dec 09, 2026 at 11:36:36AM +0800, wenswang@yeah.net wrote:
> From: Wensheng Wang <wenswang@yeah.net>
> 
> The mpq8746 has same pmbus register with mpq8785, so adding
> support for mpq8746 in mpq8785.c.
> 
> Signed-off-by: Wensheng Wang <wenswang@yeah.net>
> ---
> v1 -> v2:
> 	add support for mpq8746 in mpq8785.c
> 
>  drivers/hwmon/pmbus/mpq8785.c | 85 ++++++++++++++++++++++++++++++++++-
>  1 file changed, 84 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/hwmon/pmbus/mpq8785.c b/drivers/hwmon/pmbus/mpq8785.c
> index bbde55028290..db07b1ae9471 100644
> --- a/drivers/hwmon/pmbus/mpq8785.c
> +++ b/drivers/hwmon/pmbus/mpq8785.c
> @@ -12,13 +12,17 @@
>  
>  #define MPM82504_READ_TEMPERATURE_1_SIGN_POS	9
>  
> -enum chips { mpm3695, mpm3695_25, mpm82504, mpq8785 };
> +#define MPQ8785_VIN_OV_UNIT	8
> +#define MPQ8785_IOUT_OC_UNIT	16
> +
> +enum chips { mpm3695, mpm3695_25, mpm82504, mpq8785, mpq8746 };

Additional comment: Please keep alphabetic order (mpq8746 should come first).

Thanks,
Guenter
