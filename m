Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570276;
	b=sVZgal/QyCjClZ0xHIssmvGU7W8nxvtR1BCw4SQGLlX2dpKLNKzNOq3ZZ3Zs5iJhdQ5A
	 ZS/ESiQjUFvk7GUXv2b01rzv4zqUrDpMts+ykd/L2rv0BEDbOqLO7y+zSytCMtF9BpoPq
	 ULYapVtgdVzJIwvOl2CfGU2nkjqkpZkXgoIJNqzfdCIJY11wW1nt09hzznY9HktfK0NCm
	 0f5HQbXyo1mAIT56uGmVeV///GkaIpY5xZRMLzldo+P8qgAL5h9pTlS/D0FBSGf9dYLhb
	 av+LJQqe2g5qYklY3BhoPIKtQrtwyG62o8M2LA/fpfAjxElCsxNH9IV8ZlLpxoBeLaQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570276;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=0mYb+0BBKE2jpWymZJy8Eov0HX9x0ApAYjdxvoSA7Ao=;
	b=w8OCIxVSvCOU8MwaEX6xl9MDgHZZLtsK2fFvv6Kp9dFe6LkL8iLo1AVVXNFZ7GFp2hFW
	 SvNP1Tdo3QATZNO66ecy3JwC1UJVN9iFaX7IbmrSGZZc12u1W9FcM9DqEUqtYb74ItsSJ
	 MQ7479qafX3c4M8/iNAfwFUuvdZBFcTyjS4RRz0wmeTz+l/CCuqduhJHl3zs299KyVvJK
	 /nm8ML6xOO6vLlW6Ik6P/kleTwWhgl4FL9W9fybw/jf3Wn6k4zmjGjzJbDKvygjz2tz7F
	 Sb3o9xQnQ8Xd9igsGxT2zH08FQsHDcSWtcd3uYlFhdJkmCFFPh4msc9tFC0/ekcNl/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wb9UpXDw;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AAtJriU8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E82AA606A68B
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 18:51:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E82AA606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wb9UpXDw;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=AAtJriU8
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTGBRTn2135713
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 18:51:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	0mYb+0BBKE2jpWymZJy8Eov0HX9x0ApAYjdxvoSA7Ao=; b=Wb9UpXDwwIzCsgKU
	oYLLF2pfjFA4Whv3/9kELiFAdGAgcm+B1iKc4ktDeLess5zW0nk07OrYgsdyXk+K
	1ebhtJ1iocMh915OVa9nV6QsnKGFDdBXHSdivBTImdN9nizusA8JF5wHKarAFbzZ
	BCgW66VWpaovyzJ5GTEL+nGqNwljl7acS1eme+FxVePTzC6EoOWGHs1RPzjcYhrg
	itT4aMdbCTgncvBRaNu0Ze4A241vV+GaKpAa+1F4WVhpfiPcDzs4qJOh0vRQYSdX
	kPXFuz67wIS6wrXikEAY3UkFdHBJt7O3msCpbXt1sEfvkVO1rRaS5eRJOuBYvt1A
	TRjY1A==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juwstuu3n-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 18:51:14 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-95302c86b9aso1152361185a.1
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 10:51:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798570274; x=1799175074; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0mYb+0BBKE2jpWymZJy8Eov0HX9x0ApAYjdxvoSA7Ao=;
        b=AAtJriU86PqQvwLvHbYXJeOuDrGXZxoHevouSj9EUcGIbKjmuJwjFhAS1z9R0HAMlT
         0tWa3EFRQfe4EwS9NK8y3Wx7l5dYEvZiUPUH8uSDwWO2HQ+YkWYewP5BwNQGrb8I6q77
         CJaWVcLnyZb3x9KxOcDvxCf2qhB7Ikn9qkIcSV9HRVI+yz4MqdO/4CJ7nURhxXJLa7zH
         a05SbejEWicp94YymtEqH5sjKIQk+XYW42lCzdqwUuAJoQzdYT6Dww/7og+PCMXt6fml
         wfEhXKknjYLozmaT3t7nNqi225XpBPMZyHhrtm9VlhhwdubpOM81q638+Mt4mtXFvoNL
         ENxQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570274; x=1799175074;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0mYb+0BBKE2jpWymZJy8Eov0HX9x0ApAYjdxvoSA7Ao=;
        b=y3JY2UTjWBvOgOwwc+O9TJ5XKzqr1VChO4kybHPYru1Mb9mRPav39LQsEVK/C0dO3h
         ec58WSWD8x6lxJaiYkymfHECHUtrnhTNYjFh+1h1h48tkI6Ai14qEpV7orFMFxTzFEzw
         a9Hhw1cud6rK+HHGVUgU/LMViYvTHL38cOienTqjzW8xweAyw5iJLCkt59cIuD/PvQh0
         GX2euXd2xkM3Ux91HvMfqoDS2fAN3N+LqG2EJf48/ITrj2Eh5O6rCHO7cYcP6L7vYy8G
         98SKU85rP979kyAarZkDIQeCkbInxXYf5fnhnqcurUIX85P6C5e+La2R1LrEMyFRzpzH
         P5Rw==
X-Forwarded-Encrypted: i=1; AL+hErEFipQ++4gtFTDH092fNdiJfUPccHrb4a23a1mJoTl1NQ/tvv+fquHUiMqNllsYXKYGTjECPClPNFWy@vger.kernel.org
X-Gm-Message-State: AB4q+uEkUawD0+U0c7THaySGq682WXHf5m8VhIuu8/CQiYAFZ/jiETP0
	tibT2aqwJ2YaGfmPxDMvixsBSRUVZrLYh2TmcRa3WWPDWBU7P5ceQZxm1bFDUxH44uB+Vuq/naf
	iVnhVRwYYRiaKFTxXSPnYdc2Mdsiu0mERO9rairlkGl55J9OIIr2N+RsX30/wc/9y
X-Gm-Gg: AZFdTZd/05ltxkHsFvNQ8pRQaQPYnsR8FmuZELGRcW9DhNVW+T6fVd9uJQxhWblJdgI
	yG1ydrrYiye4ZaIUQpqJ5+6rQ+4Oksd/gnF2JynaKCOFynFAhWBaZoSY5+v1cydx3G6ZH/yqIXt
	1mDjibVbCd2abKDx3ZbyGH8LL59jL3ebmi/Zt6bvorO2fADbyABVmNDYyofv4p51TvuxT0CJImM
	ACkdvihcrxWq3gPGwQSXlhF3u4qqRpkvV9/vcNJkUf4880z62mBiI+njvg/JyBjvZIQjknvpqeS
	C0eaObVEkGer0YmbEJs/+bUIy6WAKueFfugW+cc6FF405TZnQQmBOwkP2FgqG3hNp+LWZq0jvsj
	MnAL3EtU/OSb7RA5Ksqz8nRKYcCrit/TzfpfDt+ouHBb4SyohR3fH/ywkmYuKSxvHZkwfujQUcr
	rz0NVuANmDqmQAHu7ht9TtcsAi5Cl++sUD1yoHFKDcqpE82z5odatY82dapWUN6DQyM27R/x82
X-Received: by 2002:a05:620a:4091:b0:94c:8fef:6d5b with SMTP id af79cd13be357-9562b93e29cmr5146325685a.36.1798570274317;
        Tue, 29 Dec 2026 10:51:14 -0800 (PST)
X-Received: by 2002:a05:620a:4091:b0:94c:8fef:6d5b with SMTP id af79cd13be357-9562b93e29cmr5146321085a.36.1798570273824;
        Tue, 29 Dec 2026 10:51:13 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea0aba8sm5717929e87.60.2026.12.29.10.51.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:51:12 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 20:51:00 +0200
Subject: [PATCH 1/2] dt-bindings: usb: microchip,usb2514: add the USB4604
 core supply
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
Message-Id: <20261229-usb4604-core-supply-v1-1-ac5baae11e54@oss.qualcomm.com>
References: <20261229-usb4604-core-supply-v1-0-ac5baae11e54@oss.qualcomm.com>
In-Reply-To: <20261229-usb4604-core-supply-v1-0-ac5baae11e54@oss.qualcomm.com>
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Fabio Estevam <festevam@gmail.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1539;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=at37HghI9/1gf7PCRMD5hK8M7oBS+Kr7Rmk6bTWGSos=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNAEc9U4ubKqL4FgbZMzoyFmcyRUwM9NW5lHoV
 cSVGzmdq9iJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazQBHAAKCRCLPIo+Aiko
 1cSlB/9Gkk68KBeXiVcKoraPFsUxGbc/gdE//TiXqQQEL+vN4zEArNRqBdK1geZ7YmLEqtxkXFQ
 sukSWFbVQ8AJBdo0mVOe0hnztH5/QuuPJ/NItXM8Zj1Fyye4TjioLKDYxZm0sLqrEnNJOI/GtIy
 aGDapy9UHv7IkystC0Bz5ap1hN2sU9AZWY0jwPY9JbWYiVzSRf08M6uuK5W2tA9iUXYsA7BKy+h
 ObJWAOXvRWWhGNFzn+pWaIO9LHRwbE6omSndUrXSrXFOyWRixru7eOWa4N9VOYPyZQkHOMNE9Ua
 IM/TIADpTVE4BROwXBs1+or07HGZBDTPMTk3qX1pNE8bC8nX
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3NSBTYWx0ZWRfX8Z9yYN3sQKl0
 pEGYxFpqJeT31Bf8J7/9yaUgm4rB6ZokOSAgRKwTxOVPat4hi9oZ2QTZ05HN+vk055CVwU03YqU
 bubA2IeQuK/kFZEkkLRP3/IDFXtqJ6E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3NSBTYWx0ZWRfX5FOCes/v1Ylc
 WqSVcvYplF9sYgten7ByF/Li7JZ62xwPUm3b13ixGaM3XDlPBo9IEZ5kL3lIFfJvWu2SOs6WV7B
 0Ifjo11fYcq71GHgEIztNbZdFHRQHVEfui24/fKsP/uzGmjyS4xWyDtyBRIqmEnxGgP4s/2w3ru
 XEA8Tww1TkqytzpO0WyH4T4MOwpFjQXGT5wgxWLPCothbW6CwozZygQXwn45Z+sBPKhLtp3aqeD
 mUl1KFcGvsfBkXGZOobiLyRdJbyi1K5Int/wrHX4KDUzECBGHSBs7pFDjxCxS7e8xM2bpCLXXoD
 YQ5BCcybSbGBbXI8kc/IyGVderruKQKFizDE89EyltiwzyYJjASXSLZfZVbMo7Y3TvpGATv4WEZ
 JMedd4hqkm1BCEOKNhUZOvh0pabrz3EsRIME9JgsuRJHI7AcbdhJErpqzNZsRm86qZ+4zPmRTVb
 1QTb1remp3C6Q2rOflA==
X-Proofpoint-ORIG-GUID: hCHz6zuEpVDReSoaFZBPde06gVlwlWGv
X-Proofpoint-GUID: hCHz6zuEpVDReSoaFZBPde06gVlwlWGv
X-Authority-Analysis: v=2.4 cv=P9yvFSAu c=1 sm=1 tr=0 ts=6b340122 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=_VWdckZnzgO2wWap-vgA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015
 bulkscore=0 malwarescore=0 phishscore=0 impostorscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290075

Besides its main supply the USB4604 has a separate input for its
internal core regulator, the VDDCOREREG pin. Boards can feed it from a
rail of its own: on the APQ8074 DragonBoard it comes from a 1.8 V PMIC
regulator, while the main supply is VPH_PWR. The binding only describes
the main supply, leaving no way to describe the core regulator input.

Add the vddcorereg supply for the USB4604.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/usb/microchip,usb2514.yaml | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/Documentation/devicetree/bindings/usb/microchip,usb2514.yaml b/Documentation/devicetree/bindings/usb/microchip,usb2514.yaml
index cbff9a350857..51e70de25a9d 100644
--- a/Documentation/devicetree/bindings/usb/microchip,usb2514.yaml
+++ b/Documentation/devicetree/bindings/usb/microchip,usb2514.yaml
@@ -35,6 +35,9 @@ properties:
   vdda-supply:
     description: 3.3V analog power supply.
 
+  vddcorereg-supply:
+    description: Supply of the internal core regulator (VDDCOREREG pin).
+
   clocks:
     description: External 24MHz clock connected to the CLKIN pin.
     maxItems: 1
@@ -61,6 +64,15 @@ allOf:
     then:
       properties:
         vdda-supply: false
+  - if:
+      not:
+        properties:
+          compatible:
+            contains:
+              const: usb424,4604
+    then:
+      properties:
+        vddcorereg-supply: false
 
 unevaluatedProperties: false
 

-- 
2.47.3

