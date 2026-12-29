Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570278;
	b=JVYgL/nBvvG4iPwODZZndQwu+IpP3orryYn4E46l/asr2RkTH1duH5eZRMUmOapRBJ9P
	 4hUJS5LzCXOw3VjNO8lmm1Pr64vg863//scZ/TGqjwbLyhN4LRt0mrnVPIAXKzuvXN2Yj
	 8cPa0MWDTGd4aZfhqDu/hznlMCyb8z5nglQoV+jc7oGsmgAnFqL/Lh8Fi8qau45beENY3
	 3J2rwIqowQe1GcMisDEjllIbTwvGzGBrPJ0+zC5zVPIAeSPm/a/ylrcl9jOI90JSNJcPJ
	 7ukGMFxUbcLv0QIl6IH8LRzN+RzSaP2P3fPK89K5qKaieq0KbNm1eqCfxzCfmzL7LrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570278;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Y0oWc1YqgdHAYH9G/u7yVtaj5+0CfwSPPwqqYZZFdeA=;
	b=wd8M6KgbJEw2a5HnTLhZCkEZLqzTsEUaHMv5c3B7OGqsjND5CiHcqPJEHINtkoVY8Wl3
	 56L5FTVIyWrPMRSanv3SGoncVFLbIeJvN/nZHlN4dGIwg9K0M4GDFRpDCl6kS6t380Cmh
	 7ZlZWuF+ZxSQVL1v70J08YKzKAb9PlQJD7BVy/pmNSMzkYlApwpehYPEzpJWbdt4k13Gl
	 8WHgxLsbnJ5YCiAQWwAnlwQaiI8GBTnmX3hw42SrUiGha9MGQGCAO1dPSlJ6rkjIxJ/Qs
	 fVvIV2bnOLkXn4mP7L/knSEILLQFsJuxwID3BWXBYeCNwF12qwqh1dxqSx7kJu1mEug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gikd8+Zx;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R01qyTzO;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02DF0606A335
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 18:51:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02DF0606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=gikd8+Zx;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R01qyTzO
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTGBfr43641039
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 18:51:17 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Y0oWc1YqgdHAYH9G/u7yVtaj5+0CfwSPPwqqYZZFdeA=; b=gikd8+Zxmf2qwtGj
	kaLRAP/fZHMeaKkYxVKxG36zhDAQQUlCkwKjw7Qmms3aCoDUbzD92Si+IQNW+Kcl
	maSQw6vqwdfRdaMhgi5dQ29wOCankxvmntbUPVDPFGUqXm+k2wKswaHqDrIY3mBt
	lZcG4zwMn99kEjX1n20POPoCx7y0NI4WWCEfBoUke94CNTGnY0Rg9rQMvuhmHs1v
	Vc+ydDzC4Ln0Lne1MVFPZGV8Qy/D2+nitSRT8WdpvUFgdYJXqkDTFmN0JW/6j2Mn
	0xq5mjlqaOiOHrd/jGmTtffhsZPIGy0k/IGv7tUE3pf2Wb62SKerU3GydWvYdO6G
	OJdo+w==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juphn56pa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 18:51:16 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-95452706a02so863245085a.2
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 10:51:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798570276; x=1799175076; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y0oWc1YqgdHAYH9G/u7yVtaj5+0CfwSPPwqqYZZFdeA=;
        b=R01qyTzOAIELGk4n+KahJ6EoLZv9sCYUbEIDdY5rdbFR0BNFBMIBCLEwl6aMlD7Anr
         hQ+C4GvfrzvPENM3KhnGiEl7r604h3TUJTZ2dKUEVffVcBjliedzyjDZlQA6Jm+DHD7B
         uHoqscij8oN7BWFPBrcnFO8gtKQIHeoBf6efk/bsHIYR1Kaiu1MqBThWhBrLMjZsLXZc
         VAx1OaxjwAVzqREYvRsyf2MJUVIdyGiPLyoNTXsrRAveWV9ccos1X8JYa7Q1RNUn9v0G
         EOjDL5tfvAakE69YVgCnH+vuhmvWB1KLjWCM1LozeZ73QeQ1G9OAAw/Uoa9wUVpzgsrz
         SRfA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570276; x=1799175076;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y0oWc1YqgdHAYH9G/u7yVtaj5+0CfwSPPwqqYZZFdeA=;
        b=K/bjF+xr7L9gXJ+61QWQM5QTMtJxRQNNQvNT6oGNcv9FhmcVC0FODX0jS/dv321RKN
         HwW6QRb6TQQmNY2LRwMIlbhuIcN5DScNFWPEbKfzQKNdN4pJxKAtsovkD1lX9ZLrFUDS
         xVcJXMpfhKN/1OMUjf12mjhmPreyJfVgTmunPsXgFxoaG6vzVSpmMsWwqdwVMXASB+Mp
         U4DUK04rjrHKat4W28hecI2HuhmzDSmIAkjkHSBI8CrEuC6j6jyXfVYXtavU1TTtpuf6
         x3fm5nci4fWSCUPB8wRCFV8we2NvNaQlY3kQIcyWxkMSYJyi9QNZn/XknA8lirYsPAOW
         9vpw==
X-Forwarded-Encrypted: i=1; AL+hErFcpREgm1M6OpH74GebgnwbBJkVsP+69cmqyMlmnwfwAn8tr0nnrPPyEnbORS9TZvjayR4dD1iWqCqP@vger.kernel.org
X-Gm-Message-State: AB4q+uHeqznPgEdRynocO0ml8XkQ4Rx6rRfgRARnT/CYG0BHUH0Od4r6
	uvcYP5/xRlGS0NLHQ8gjiyANiIMS9uPHNQmvQuTWAPln8UzOuOjDpHZymspKV/Rt1Ecn7aZeriz
	52HW4I/5tjS/qX0UL9p7RX4b8882ZIeuD6d3cs9cXk1DOei9gawgw2nbZRKcTmHDt
X-Gm-Gg: AZFdTZe5BbDuCioFlXtzRqLZBiYzeAWPFE+cfj4ZTEWhpX4kxTshR/1vM2b97ZasKpw
	qWt4CUNSDejj3rV+sTNSz7Sn1g9t6ZGWOY11VQXABDB1PVy8fMFLCMsYGiA3cVRwzBYQOegthMZ
	g7YtgdUg5KQQKJ/hS90r9O18ftYuRQvJaFeoC2+6xOqAVUAn2WNfgTIn0yAwWsvb6pWEMj9NDmd
	Qxa2jDYN5a1fvSlzJCttq6wQIMMFtMBHzUggavj+1fF5xAR2YfNVLHIhxaHpcZ9z9a/ihB56l86
	F+EjBhB1kZchwaLG8W3gZPmUsPP5tB5Ujd+weXH0sv7wVIC/iNOposTspHgMtG6wSye9kZ2v+Rx
	rBSKQ2gdNCchc2XFTFw2Xm5JZLJuGue49qOV6Ylnm+PlDz1SthErw77tnPI7UArWj4phTx8+7hI
	ALvTR8eEW5qlfz2+tnLWQ832W5qPPywPq8OkQkUuSE7UyR0g0E3rBgdqFtDvvnORshkth0wecF
X-Received: by 2002:a05:620a:31a7:b0:95b:d226:2acd with SMTP id af79cd13be357-95bd2262b6fmr2711446785a.68.1798570276143;
        Tue, 29 Dec 2026 10:51:16 -0800 (PST)
X-Received: by 2002:a05:620a:31a7:b0:95b:d226:2acd with SMTP id af79cd13be357-95bd2262b6fmr2711443085a.68.1798570275673;
        Tue, 29 Dec 2026 10:51:15 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea0aba8sm5717929e87.60.2026.12.29.10.51.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:51:14 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 20:51:01 +0200
Subject: [PATCH 2/2] usb: misc: onboard_usb_dev: enable the USB4604 core
 regulator supply
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261229-usb4604-core-supply-v1-2-ac5baae11e54@oss.qualcomm.com>
References: <20261229-usb4604-core-supply-v1-0-ac5baae11e54@oss.qualcomm.com>
In-Reply-To: <20261229-usb4604-core-supply-v1-0-ac5baae11e54@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Fabio Estevam <festevam@gmail.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=976;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=SVmsDxd+kUFNIoCiJL1FCdEIqEoANhI/9Cm3+2bR5XY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNAEeDh7GxXhTSkQpW7i/bu2cpLcjjeZRTr+Q+
 JAU3985otqJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazQBHgAKCRCLPIo+Aiko
 1QaXCACjE/G/Se7PGm4QEqOZT6ZsbQhmEIKqJ/arxDU/CJ+ir6c6r3pDa7XjdRf0IPN24zhnw4V
 sf+gghCXGaBcemi9848p95OgekjzYr8lqMLiMjDoeSTdsWgjmAjuLbK0bLZ4DtYrybNLDScsYEo
 kx6O8C+SWV3aMuQFe6maIxFGMc0qrdWdcuYssp247J3OXXQJpsBuQEtrtHfv7+YOePndRVIpwUy
 W2GRE9McNv6bYLI3cAgAK8DzSJiotfb3yeoZn5xQlP+XrapIeN75Jf/7E9Hebtx40ibbjor1XkB
 6aEKiVDu8tZNLBJZXkOEpLwfjr53G/5QSp6WdIMrFqiLApCa
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: 4-mzNOOquIL0mkQn9kZMpictsLx-IHfx
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3NSBTYWx0ZWRfX8LmCr7DwuRGD
 ljN7yDySjjfD9scJPJNRJ2/g1fhNiCbFyWi4ZejaE5ojnGTTD+WulnrXtfpMHP3fCLpkpGpTget
 bSWJPS1xTRzBrCvB9stBkIDzkW0hT9A=
X-Authority-Analysis: v=2.4 cv=OYMNnRTY c=1 sm=1 tr=0 ts=6b340124 cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=LX7AzTROVOKz6jenkbkA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: 4-mzNOOquIL0mkQn9kZMpictsLx-IHfx
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3NSBTYWx0ZWRfX9wiBpqOt8HkK
 o4DorfRZKLFjEqAoF+tgU0XpgDsXO4f5/1bnLefvwH6V8tHABYxg2/kT9+L+u87vlxAVNs27USg
 cFRFHTmH3PrZuHqkTbWKcyxuEQSBScY5YgQL8HVksHwZPbjUhym1owafXn8T89NoREdHI5GV8Nt
 GIr0xpdY5cKASb6bT43a/s6mK4uQ5P1/LFBLyY9eA+BNL+Jbm0s3gseOc7Zq8c78JTVCwMrSo/a
 sDXUVuKSveyxGh4Fq95zXaPmqzztO3PPVZTGUOrc69p/o8GV+WTk7Po8VBFJFQ8R8/wZQaQ815d
 b/yCKZy5J0XpY4XoKpeOohA2KiK57012Lk97KGaUbC6sbrif9VAd3tn5qbkM3GpcJ7DiUqO3ESj
 kFpS6sRT+jx9pwSC5TFNXkFH4PtoGyHUYLxBLiiz2OO1bc61j4I61Cts4EGm4i3F8OJnOss9hn1
 XjXodjGv3xF87xt4m1w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290075

The USB4604 core regulator input (VDDCOREREG) can be fed from a rail
separate from the main supply of the hub, but the driver only enables
the vdd supply, so such a rail is never turned on by the driver.

Request and enable the vddcorereg supply too.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/usb/misc/onboard_usb_dev.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/misc/onboard_usb_dev.h b/drivers/usb/misc/onboard_usb_dev.h
index d353cf000d87..a983b475a81f 100644
--- a/drivers/usb/misc/onboard_usb_dev.h
+++ b/drivers/usb/misc/onboard_usb_dev.h
@@ -32,8 +32,8 @@ static const struct onboard_dev_pdata microchip_usb2514_data = {
 
 static const struct onboard_dev_pdata microchip_usb4604_data = {
 	.reset_us = 3000,
-	.num_supplies = 1,
-	.supply_names = { "vdd" },
+	.num_supplies = 2,
+	.supply_names = { "vdd", "vddcorereg" },
 	.is_hub = true,
 };
 

-- 
2.47.3

