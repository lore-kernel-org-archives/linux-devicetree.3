Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798728846;
	b=OfwIwvBZZGwOhuLp5z0VdTUllOiJPLb1rJtFgXgT7BoCWDagYjdO+Yxw6o43GJHkkqnv
	 tQyNKLa5RS3Y/BQp8cUNZsC3+97Iexi2LnmLIDGbh7NerAiyvSuHbU5lOHIRm6Y3Se9D2
	 BesLgK5FroBAEccd8fyRCe47V6ViutGW7q4GnCcCgrlLoDJzZEMbDCCBrr2pu/dKfEajG
	 38aZhzYE6aKTCsML7d3uLJljJ6EJyPYjqAaOstaCNec/M2djMEsd8fpPzFmfkaRmqYh7D
	 Agipc5tJcHOUCzG093L/wtVY1LTZVGCd72lxQX0U15Bfr5GamvCQXvoY6RXyyNzX7dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798728846;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=6JCepWu0PowlM7Iy4MFlHLmXNNou6ruP0NhS3p/D+wI=;
	b=ESM0KWGICuV3lBedG81HgAaoorCUMHGzKIrDX6frpI/HZc2vHFaBep79QblHCGlrdLuS
	 fK220T6qs7MormDAX1rTwhgpa0RuDVj9yyOKV9MaisRCYWSZZmBY5VwGVN9OrlpcjMk3O
	 alJuLlmV3Njhc+YFJuwnGDunedMKoKOL0bwJZQqXptpr5qeCjlIHDOTD2YuyEFsjxyLG/
	 Zlen3xyuw+2BgQuzC5LILFRcKea8KuBunr1pZHb1Ne+KDGl5AW3z4e+yF+/vMb3ZT5UeE
	 1azfe5J1giszD0D0ZwhK40OJD3rfgkcEkZOSXBBkO7Tog+GWBmdmEBMHuOO8V7BcieA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OB2H9ERj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dNllQgwD;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77E18606A685
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 14:54:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77E18606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OB2H9ERj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dNllQgwD
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BVDVDM31871908
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 14:54:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=6JCepWu0PowlM7Iy4MFlHL
	mXNNou6ruP0NhS3p/D+wI=; b=OB2H9ERjjDQPnt/BGO1VG9rrChCSVHp0NQSNbJ
	lhCPKvYlV/M8AVFSegYZFSZ2sTJNRF/I0JT45uWeG18ywkn7rcN1xRiCGt+RO05r
	OmYtB/rWC1rZPYeLnaDA9oBx+pywmDbTJPNCXPnNOX7G4e/jAHRear/MCl3GxA5F
	jObRkRYiaKvLXh78rqGTsk8YMj8Meofvc2RZcyDCteoA0q33ZXkm3rAUCAa2K4nT
	NPZUUYhTkif3yV4Gaq6ecwdR01Kx9RlUZRyjt0cQLhWgbOowA6bclmSZ13YX14Wj
	iuZZbXk6PbPIVp/QlurpVB9eEPIOxm7h6N+93L0DGLRCuRHw==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jwr0kr5yw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 14:54:04 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-95370f75e01so1088372785a.3
        for <devicetree@vger.kernel.org>; Thu, 31 Dec 2026 06:54:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798728843; x=1799333643; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6JCepWu0PowlM7Iy4MFlHLmXNNou6ruP0NhS3p/D+wI=;
        b=dNllQgwD9AzBCIQ3Yuq0uF92uaWQV41tao0XBAcZbjIyUDbv3fybhdWQhtnhyK1g3e
         LHcrczrhSijw2z+x+8VknJTwimRw2SyUb4h6OJNwEqywAV77ypKTKYmtAyeIsa8/0W8f
         ZtpmKSY0ayouIgwiUfh0PKU8KQbo7xjlGkl3ngd9OkVsxLg4/6k/a8/R5Us3kbjFh2gr
         zbitIZzEChXqBXJz0eY1IBDt8sPaGmny4R0nswm/CkWEZBAG9+Rjyst4i4qsDGBSD6pw
         1KKI9LUuIWsaPiKLmAqAWWbFBy0kSi8cOm1v11gWeLwBfCCm2XIalxLoHsFQlZQQe5U/
         YOQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798728843; x=1799333643;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=6JCepWu0PowlM7Iy4MFlHLmXNNou6ruP0NhS3p/D+wI=;
        b=XoEXeZZJDDrTtHMmQvI2JmB868N/zAWIopC1DJI0Hq5c2Km/ZDzaCecpZyZAsa5b28
         p3MnNA0coPQnxqEqxCiA0LSFd0O4lHYWVZNB+QQJWeiuNIFm43mGvxcjYWyCWjGNZTGg
         2fWlmRuHvq07Rvg/zvGpjDhoz/hZScqEElRijEVzig84I+KMFg+gWaNRaQLT/kn67nPI
         sf1ZU8Y19y9EcBdh18tTt7u2+YouoTTu2ls0WpESQ7IfO3u9fJrtN5lfUnft1WxuJbG9
         VP+YUXQuLmFrelFA78Ntz2EPpjWCplXami+SakUFYsgJZcL8caoC0LH8ji1QODix9qYS
         XJyg==
X-Forwarded-Encrypted: i=1; AL+hErE4bA3CA6bvLoxYEszSJIzgVCWvCvIJyIBiaaML3lLbMks1oOLElu+vXa4MhBzNIlz1/xiJBkWmVkV1@vger.kernel.org
X-Gm-Message-State: AB4q+uHC5Kc45z9IZrpb9Ha2Ca0kcl9Twzjhj5BsxUjEKC6RRrRSvkg9
	X+LZQM7x3GlkhrjoG4zTuHjbasUie+cXO9GJPJuCQdaq37zZ0Q4X3rsG+EPrDTHBiH8daqt+1NS
	EyAu16+q25xTeE+lOcvzgiTFQCKCntEC+xikbxtG2/mRaVm7DJivfCqi6Ud7FEF+x4D5aR3Vykz
	lacw==
X-Gm-Gg: AZFdTZf3mQh6nORDH/bbCKsFh+ob/XQ0CVVu8lUmO8bIy84qXYX7aNX/A94exbtlBhY
	8dxrqVg4nS5j9tyMZ98Pug0ZcoslosFxG0zQXkD28AAR0PL8xiogFedC/WQup/+S6Y9W4C2QHX3
	pU/NHXkhSBkIdVRci8FCHFe5MNvD8+KTdYJlPL7J6tlJUq/5Zqh6eg1QwFxrJuRwibsu3bH9WR0
	+TPc6s/JqP0SREeqvt02uS6/AM1KQVZEIj6mzG6hP36D6Cuv8GsJiiwy4qCK/jaHR5ENPwKjKfQ
	QRy0kVz87g+YgNUzTBEhc7mjCfFV0jellRWF458yimnZnD58zHc8fIl1or0raN4+x5DsLLHvbSh
	XSbRZPAvku5tgz+YNGvw64Wzlny1n/CRc8L1o5ocyVa3BIM4vYy80XAooiTFaJrMzfHVUz0C8B6
	s71FXBbr7sfG10FmCRTWfwgkTzG83hOxXuuK5TPJuDaVGfoQZQCIxdQqfGcJEAwvv+5qADLDWP
X-Received: by 2002:a05:620a:3720:b0:95f:582:cf58 with SMTP id af79cd13be357-95f0582cf5bmr3221821485a.69.1798728843489;
        Thu, 31 Dec 2026 06:54:03 -0800 (PST)
X-Received: by 2002:a05:620a:3720:b0:95f:582:cf58 with SMTP id af79cd13be357-95f0582cf5bmr3221815585a.69.1798728842839;
        Thu, 31 Dec 2026 06:54:02 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3c42e1ac8e1sm58426571fa.26.2026.12.31.06.54.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 06:54:01 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v3 0/4] usb: chipidea: prepare for the MSM8974 HSIC host
Date: Thu, 31 Dec 2026 16:53:50 +0200
Message-Id: <20261231-msm8974-hsic-chipidea-v3-0-dcf4819fa96f@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAH9sNmsC/4WPS27DMAwFr2JoXQX6WFKUVe9RZCHRdM2ijhPRN
 hIEuXvl+ADdEBjgcR75FIyFkMWpeYqCKzFNlwr2oxEwpMs3SuoqC6OM10Y7OfJ4jKGVAxNIGOh
 KHSYZk7ZOpajQtqLuXgv2dH97v84785J/EOZNtiUG4nkqj3fxarbcfx2rkUoq1C63vQX08DkxH
 25L+oVpHA91iPNr7yp4W+or836AyIlRbiGaT03oc1Aa/dFDMjY6yDr61AbrdWhjdC50Cp2HKnv
 9AfyrxgUfAQAA
X-Change-ID: 20261215-msm8974-hsic-chipidea-9a1350a90e34
To: Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Xu Yang <xu.yang_2@nxp.com>,
        Peng Fan <peng.fan@nxp.com>, Peter Chen <peter.chen@kernel.org>
Cc: linux-usb@vger.kernel.org, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2626;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=4FwClv/0yP0MKXefxL5O8iqXOfngsu3amCDIVCqNtMY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrNmyBmSQ/iuv5QrxHBaydCahsi0i/eFM5TK4b2
 FBAaOGhnUSJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCazZsgQAKCRCLPIo+Aiko
 1SNTCACeb0/ZxuATzA5BkYiH0KDoEIM+ajpnGC2NrrwRBoRYCHmwxHI1in/WuF2SXECGzrc7rB0
 E7R/K6iwITWMEaCZhe2xBBNmD0BKmeXYYUbb0A60B9+EcYU9o2LW+kAhG1uaUNMKRoILTBqVGVc
 gwOGuY7y5YcCEVm5KdFihtQNUckjp+znO5KFJsr8AbWTTzfbPbR3UWzc6yEDjiO2vq2Iq8AKDB4
 yv3yFsv4RJBYwxUBD38iJMK18Od/+NcIOPNQ57TRGBSyZ4vtAO7mQSzqE8gUhZy/xxGxY3/qakl
 Pvv+Srp/yfLLmh8wvQ3Ys7PkG2b53cQS4TmHJdSaLM5e9FGF
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMxMDA1OSBTYWx0ZWRfX6jXjBgcGUqLx
 BfzO60DU1S0ERrfC7StqAjf6bXD7oPWQh+eiiOEeoGY1j6luYSgN0nIOzfjmJ9qiq+qw7iz6Z59
 28p1p9IKG4/FkS9ssL8+p8oiPn4hveURwHMSqEwvCLGIjKh3AkOnWn8a5N8K+0DAoLKntNz8KSi
 jWthAQVV5tZLBdByrCZvAnMADBKRMuCNOH7Pri+xAEHJCvrhy9oIHLRXJ97D2rBKeIxerrEv0si
 ap4tJU8tQQSrCGjCyzIkYDbTJQNQGWH9Dko4lm8LwmlAHeCegNGkTsTeuOx0uQgnI2cftVnPbY1
 zLE4jMIQAaiJxzBXur9SOlTRSrH/EPEkmacDXxaT9yyWnO84+t6x7fWiOOjJ3Lt/dM+rd7kKX0H
 RhKxlSwhWIPYuedNcDWciSJzf9x+qxQ+7DzzMNBQxNTodAooAvgRiuD7HlauVqoMBUsUhuD2K0P
 F8Fb4IKN2FK3FjT7ebA==
X-Proofpoint-ORIG-GUID: -pgGHKh4hAUI7pEgULLxrUH1ULfreSEM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMxMDA1OSBTYWx0ZWRfX/WGb7K8FHdOd
 IJBca0hHDbs12OHKOyKg+AGuJloWYmPlsIOieijLyYWPJdXF4R2JQ1wH+Pm21QlC8cMkaozhmwC
 b8G1RDO2ZIH5Ua1hneniIWEEAlylcqE=
X-Authority-Analysis: v=2.4 cv=Pp0G/AM3 c=1 sm=1 tr=0 ts=6b366c8c cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=Omj28KKpZ-FVR-s5TiMA:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-GUID: -pgGHKh4hAUI7pEgULLxrUH1ULfreSEM
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-31_04,2026-12-30_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 suspectscore=0 lowpriorityscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 adultscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612310059

The HSIC host on MSM8974 is a ChipIdea controller with a dedicated HSIC
PHY on the ULPI bus. Bringing it up needs a few changes on the ChipIdea
side: the binding has to allow the HSIC PHY as the ULPI child and the
VDDCX corner vote, the MSM glue must not let its power domain be turned
off underneath the running controller, and the PHY needs a hook after
the host has been started, as the HSIC PHY latches the device connect
at the moment HSIC mode is engaged.

The patches were posted as a part of the MSM8974 HSIC series. Split
them out, as they go through the USB tree.

Runtime PM support for the MSM glue (CI_HDRC_SUPPORTS_RUNTIME_PM) is
left out on purpose. It requires low power handling for the PHYs, the
HSIC wakeup interrupt and restoring the controller after its power
domain is turned off, so it will be implemented separately, for both
the OTG and the HSIC instances.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v3:
- Moved required-opps to the top-level properties, disallowed it for
  non-Qualcomm controllers (Sashiko, Krzysztof)
- Checked the phy_calibrate() return value, calibrate before the OTG and
  i.MX HSIC setup, dropped the else branch after the goto, fixed the stale
  dwc3 reference in the commit message (Sashiko)
- Rebased on next-20261229
- Link to v2: https://patch.msgid.link/20261215-msm8974-hsic-chipidea-v2-0-0e15b4f3ce6c@oss.qualcomm.com

Changes in v2:
- Split out of the MSM8974 HSIC series (Krzysztof)
- Dropped the asynchronous wakeup interrupt and TX FIFO patches (Peter, Konrad)
- Fixed runtime PM terminology in the glue patch, dropped Fixes (Mani)
- Dropped the NULL check before phy_calibrate() (Konrad, Mani)
- Added the required-opps binding patch
- Link to v1: https://patch.msgid.link/20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com

---
Dmitry Baryshkov (4):
      dt-bindings: usb: ci-hdrc-usb2: allow the HSIC PHY as the ULPI child
      dt-bindings: usb: ci-hdrc-usb2: allow required-opps on qcom controllers
      usb: chipidea: msm: keep the glue device from runtime-suspending
      usb: chipidea: host: calibrate the PHY after starting the host

 .../devicetree/bindings/usb/ci-hdrc-usb2.yaml      |  8 +++++-
 drivers/usb/chipidea/ci_hdrc_msm.c                 |  2 ++
 drivers/usb/chipidea/host.c                        | 29 ++++++++++++++--------
 3 files changed, 27 insertions(+), 12 deletions(-)
---
base-commit: 7fb701e686ca2395cb196a473617499557d0e56c
change-id: 20261215-msm8974-hsic-chipidea-9a1350a90e34

Best regards,
--  
With best wishes
Dmitry

