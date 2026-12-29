Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798570275;
	b=TtAbNsWkoN8bP0angRzemegn4C0Rb1yhoX7A3vwf1RqHRk5Vs2aE7/I8d4v1yGiDbxYC
	 7gcsgPCg19Gvv3rSnaA8ZXVPE6ftqxh/Zz0Zt81A8xF7C9mB5SuuvsCEzSIOGFn4OqwH+
	 poJudoqW+SD576dpD+h9s1QspjDUlKuX1SYOGjZZVcbhfyYsfn8ssiqrxFAMqRRBY21kd
	 CW+sq4HdPJj3c+2W2EJsDaMTAVFhejV1ni43HoxA1Q//nyfUNsw833k0vn9rQMZO5yIzQ
	 zNgejprOK21iWL4SC6e6Zqi/GauhUzPlYvcM7D642eb9vaK0co1OxTMUUrPvHpe3SdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798570275;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OjabaQLNejI3H5tNrrcbL348I19XRt5r1zW+7TQ13k8=;
	b=OuFJtXhm+9FhSbCh/tYWmsMz1+gxxXOPXLQu+IkIrAYZzfAAliPkCdr3bZmftgyyt6TL
	 IoGWhCqJRzfB3tuQNy1JwfCUU+0xfIdiljFx6vmhT01bMI4G/DHk0jDDY8soKQZtVJ+jX
	 O2ym7Ao2p/SQKKW2oR/1bOo0Z5OkAOsmR5GynsJZP+zi4+sJG0l8VIxkEgyXBkAvnaxd4
	 qSzxgpwBwaPK1GOHTy4+Zqhy9NtQ4pM6SMSoRDWAQHT8MBIV9lUSk3c0VLlyXIEVWN9FM
	 TVd2a158NsXgd9TkVDChbXDTtpSWWUgZ2YCc22+Y1Clfo9x5xYGvAJjpoQXpQzcMiGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DCd0UjuN;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jd5Ktgfp;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A705D606A335
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 18:51:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A705D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DCd0UjuN;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Jd5Ktgfp
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTGBxpT412886
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 18:51:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=OjabaQLNejI3H5tNrrcbL3
	48I19XRt5r1zW+7TQ13k8=; b=DCd0UjuN48/bJ0qHxfuh01GboLe7c5Qm6wF4sw
	F/j0JzcveDixKKGg1JE843Ne2Xs2vic1ZZCtEtcxQ3BgP1pzz7OPSNtSDQt8+Eih
	HipKGLAYXxjP00YUWzu+6J9/mA2/Go86+vCH+Aw6zNE2vaUranaQ9oemn5j/DBom
	gO1c0jZVbS295fqQrhkQVFn2fvt5XvXAEfHIGicorwWuJQgVw61sRrCwBOBfxFv4
	HXmhvw3HJIp9UTB75pAt70EvToalES1NAWcGo+NXDa2aAUcLafB9yNiiY6qPWYDL
	g6pW/gs9UqX0BSkQPDRfgZRJNvzHz2BiQwJu7O1IB09aK1FQ==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvf89gmym-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 18:51:13 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-95370f75f10so1271423085a.3
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 10:51:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798570273; x=1799175073; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=OjabaQLNejI3H5tNrrcbL348I19XRt5r1zW+7TQ13k8=;
        b=Jd5Ktgfpr2xIDmB+cOc5RlDIVlFu7FeitUUikLbmXZTbgilRaxwtDlChfr9n25N6A8
         GULTuS/F+sC3/tnnMF7uohNAVMAGj7jKNG6cDUaNrQXjXyelodi7LcBtI/FoLSesTlkt
         Vep60tsf2vaVGM0avS7xu0ERouBXgCRWZqe1jbsjSsmmLxcJEux7HQT6tfVNRLgEGj5j
         ZcNU6kDmVyW99MsKk5ZHEo+KvX1otiuq0FOSbYFkv4TvU7LHBipNWQg34k3NksZe2heM
         XMHjD97jlTAueQnKUU7BWBsQve6fFVCy1MRBIlWk1LwEzgW+L2DJvwEiF/B+91ZswOpl
         MkCg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798570273; x=1799175073;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=OjabaQLNejI3H5tNrrcbL348I19XRt5r1zW+7TQ13k8=;
        b=StzO+8k08Al/NJ6Yp0riL3IqkoCBMITOBAc1guC/zYhysHhomMKmnK0P1l1aikg34m
         UX14Q5t8BBugPT5H2fWWe0u+RUh5uBdz7YcD0TbRAFZAIenqvSmHWSWjuH32zMlXlAEr
         rrxrSUlLMWb2Nl7Fir1UgU6ACxqVenqzlDTd42QMDed+7T5WlZaUsYJPAxaMuMR/Fe3S
         QxLtP3XnixIgVuXVE9sPumG42h+nvcDcaYtCFrqao0OrFkRMDePjKVzzh0Q8Qo+w5Dg+
         zUbDB3MDATDdlbjSSnj18tonNLQ4eG4N6L24bIJzXsUdrK6d7j9OaVkWxV/TzSz8bl4S
         Bdrg==
X-Forwarded-Encrypted: i=1; AL+hErGqc8HViHfe149okCR4JyM9ik2wl+tyG8DpSAys41ZwKaolufFrkTyQpFUrqseRUTJRoAfhvPOLZsZi@vger.kernel.org
X-Gm-Message-State: AB4q+uGyoqVG/Ltrokz2l+upmYJlcLGlj2OajAn8KZ4Leo6RNvlrOUAV
	2iRp2gWF/E4QvbTC1jYmsXBjrfVqy2ZnKZxHZ7vX+cvytid+h7x1GT6rqEqADttRXK2TTHJOLzs
	2ifkBStL7A1oc+/AymKU7lXUyk4jov3kHeLeWZC7ii3V6rksLWlbJ+HNjb4VgtDWq31NMYWk016
	0=
X-Gm-Gg: AZFdTZc0YYvYw7FfEV+FoCFx3k7u+K/dsEcbH7vpB0QYKzRZIBCSnYauKljdYz8+19y
	1VWqxanxi++XBqgV0x4bOPlPuMbAAx8W3fgHsF+15mNXEj7R8EwgbvSb80GkvwTXjGcn3we5IaQ
	V/en0Y0D7ICvUUxn4y5oTlHlIiWu/hUn+M9Q299LJ7rTZJGxtdeUK72cj8LrNxt5xchQXp8THcU
	WMw4V7Y2+dKJiMMZ6SOkuQHmTpsbIuqHlDWcHpG9DnL7lrc8bkR4xKWt/Nmtn/aTvGC4XTbO5I7
	unicrRtoQoNlvM8iNQ3e8uNH2HuKbJYM61qdOTsMG7YQNPxFV8bylrfHUvM6iCk7whXCmPbjINN
	lM3hc3RIgZaVzoH2g7wUafijn3/rr3BAQB2SLPmHGR9rWdybRoABaiEI6gz0bzV0QsbDD0zQIqG
	is5t+X+Op9XbaOrfPchspIpn6mUCjSuaTyJQwl/IOC5+1iDXCdeNYxHZP3MStucSHIiwkHFqd9
X-Received: by 2002:a05:620a:2683:b0:958:3e06:daf with SMTP id af79cd13be357-9583e061090mr3676065585a.36.1798570272773;
        Tue, 29 Dec 2026 10:51:12 -0800 (PST)
X-Received: by 2002:a05:620a:2683:b0:958:3e06:daf with SMTP id af79cd13be357-9583e061090mr3676060985a.36.1798570272292;
        Tue, 29 Dec 2026 10:51:12 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c57ea0aba8sm5717929e87.60.2026.12.29.10.51.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 10:51:11 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/2] usb: misc: onboard_usb_dev: describe the USB4604 core
 regulator supply
Date: Tue, 29 Dec 2026 20:50:59 +0200
Message-Id: <20261229-usb4604-core-supply-v1-0-ac5baae11e54@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIABQBNGsC/yXMTQqDMBBA4avIrB2IIfh3FXFh4thOKRoyRlqCd
 ze2y2/xXgKhwCTQFwkCHSy8rRlVWYB7TuuDkOds0ErXldYdRrGmVgbdFgglev/+oqO2VbNplsZ
 2kEsfaOHP7zqMf0u0L3L7vYLzvACAmfc0dwAAAA==
X-Change-ID: 20261229-usb4604-core-supply-ce880d47f7b9
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Fabio Estevam <festevam@gmail.com>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=910;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=gkBNxLYI4wfFLFkuWbzgg6dEhsbYgP0esvzPIhUgK6Y=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNAEXzzlUl86F4NrpCPWFkJEbEc/xznm2h027m
 JXvXrikyriJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazQBFwAKCRCLPIo+Aiko
 1Sx/B/0V+242eAgy+Od1GczWe8JgGb7qzGDt2ivdg6MHmF0rqpPj0f1pONZlqS/NLO1WaVSrNUX
 vhEk8mmIfJfumRpSUr5Db7oKLJSzx6fFUAyhW9yXiEgYkRxqwyB24pC/SyGHC7OF7DsJXc/qr84
 D6qxwKRj5vDh45Y+kBVfzo7owIorywImZoUZncdsMtSHjPaMsd6nnIQxjV/Q0ntSMY4jpkMOide
 ZGeOF0BdknYIVc2mWE5VvYglTro5hdzRqYxVgNbxrmYuPU2eeK3tVGUFzOIvl2C578h13qoCE4B
 TzVwtw4dr559oklPbQbSwUexpjC6rDocZcSeOm5V++el+Mg1
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA3NSBTYWx0ZWRfX5GGHEzabFJBc
 33VR2mIjxo3OV+HjiJroDrDYljwxFZm0qbWAUFVAQkAdPGE4Dw1gjr0PEGaA2tFuRgcylI5jOwN
 lJyn432yOQBMLJFyQQYyjdKgGlAKjO3J+j4Cfml6kHpOy/V2L5bYd/TrtYSRp9qcjJ5znIGol9B
 h+x/2oKNmbWGwVmMdCMcc6DNOEQdlL47QZwMexW5nw3MYp0qszQPXkrk2rUgOr/9eRoFB6BJl/J
 m/BYvteZC7krS9y3BzUCPR56JJn99byycgAY2BxoBWtxV/dreWarutaFcLiWTP06OsTyL7UsxT5
 KKc2lEY5d7ng3HKJDBtKn9xzX49DSyWCxYFeuAH1TQ1/PU87QTKbuwWJ4pnIPBMJA13f7wmvq40
 pRg4+Wnf6dFho/3/GVPOnU5vIiCgG2PZaqykDtgkOWDbjc+gd3U8xsCu3rHh8vzs84xx8OxkgDp
 mSVehjg/dtHhUY5XzZw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA3NSBTYWx0ZWRfXzxDlvbFv16R8
 PVHjka0t0Mbklrf57aoVbbZEHE4BYxX2m8hCMlLXxVxAwVPPd5KaOJcxkgcSm/I/15x1KJwHKP2
 aGiQp8/vYkf6NriJSHiX7qKEygHzcJM=
X-Proofpoint-GUID: 9rD1eSwdSxqzTRAs19vjI0uwdq1StQ1R
X-Proofpoint-ORIG-GUID: 9rD1eSwdSxqzTRAs19vjI0uwdq1StQ1R
X-Authority-Analysis: v=2.4 cv=LPzz05W9 c=1 sm=1 tr=0 ts=6b340121 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=OdUm87YX8kgDLwHM-4oA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_04,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0
 malwarescore=0 lowpriorityscore=0 spamscore=0 impostorscore=0
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612290075

The USB4604 HSIC hub has a separate input for its internal core
regulator (VDDCOREREG). On the APQ8074 DragonBoard it is fed from a
1.8 V PMIC rail, while the main supply of the hub comes from VPH_PWR.
Describe that supply in the bindings and enable it in the onboard USB
device driver.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Dmitry Baryshkov (2):
      dt-bindings: usb: microchip,usb2514: add the USB4604 core supply
      usb: misc: onboard_usb_dev: enable the USB4604 core regulator supply

 Documentation/devicetree/bindings/usb/microchip,usb2514.yaml | 12 ++++++++++++
 drivers/usb/misc/onboard_usb_dev.h                           |  4 ++--
 2 files changed, 14 insertions(+), 2 deletions(-)
---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261229-usb4604-core-supply-ce880d47f7b9

Best regards,
--  
With best wishes
Dmitry

