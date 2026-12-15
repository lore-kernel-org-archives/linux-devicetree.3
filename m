Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343290;
	b=IL+u6KsOTWvLNr4u2umy/KpW2OgbJmnZBdceyBSqSeik2Iwty1ipy9ffGJl5mfRNxc+8
	 /Zjod41GY/3EDamqxu8CydjBN3iTMevVfrewVHWBMnkW5+1jslOBv+wt48VzFDoWc3Z8q
	 90mRLlg60AThxpKIY1Slop6YjIaSDD9qQE+zUNhJsNVDPWmq1ydYTmk91og1Po6MuVftN
	 aR4SXdozj9qa1kGTetbWfHN/sacUIn23sZsUethKKUVF/BEPUlV05uCEWB7D4m4+/FbLA
	 jJMXGcQm5DLP89ktj1eu2gb7MFC3BarAMyAwOKkrT5GOM9OlABkDMfF8W6zdgQWHzTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343290;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rEI2nFli2RQ4RsjMpzLJy80ln4O83KalMckTvivDSQM=;
	b=dZ6GY2czKPsGBScBA0Ufj7yANwUFRn8lJ3Bwy5jXDbil941j1i0QdmfaE/fCvxC8bMHb
	 jnpYZMl864cyz88/Hzmm4RKjsi9sQ464Iq4U5oVDWj2JjBMN6n9wGO9GiNHO6v0tnZ/c/
	 SdqLVMvaPgsH4veKxKZvQXAxK6tFNlYMauZbMViyME4io9qFcF3+el38i0cEDeN1z+vE6
	 Kzba4GOHQ6QbxaYvJsp4Nc0Op/sXZqiTOa5WJZRUn74kCdoigfglJ/19Ctu9xRSAzLlw9
	 mfehkYMHG8hG0gkrghIxfFW7cekbtHFJ6Gn3X3onBgzcl0RV55sB7KhKcPnzEO1IYWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QeIgNrUP;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bgfr5yf8;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F15606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:01:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60F15606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QeIgNrUP;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bgfr5yf8
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD1fAJ4091065
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:01:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=rEI2nFli2RQ4RsjMpzLJy8
	0ln4O83KalMckTvivDSQM=; b=QeIgNrUP0zmAxcIDUfNi1NUWKioCWnS4FwSSvJ
	s6MByU75pDgNRRVxj5TiFMpg9EFPKzU4hVtwuUkSO7eqdfFlsiUBaY5o7VwAai6j
	gnaz6aXbCpn4aMcWVUHBjqAGoOHPno2vX0Tk9ED+2XYszrUTqiNMiGFrt3o/LBgp
	VD7jt+wlaBGX1ncWVYEDYzmgX3kKasBn7huFaI15D/2gk8z0iLOCgOxrs+qwn/Ej
	QrL5jAyYEbO2LmepT1n+kMSxhScxPNyRzdBTBLJxab5TJvxsaf/PLftKbRk+w6Jl
	QtnajlWAYBwf8qr/uQT+QsJN1d0lp0D4DLksopJP6TsnUz2Q==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com [209.85.222.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sbps4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 14:01:29 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id a1e0cc1a2514c-9a12a786133so456030241.2
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 06:01:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797343288; x=1797948088; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rEI2nFli2RQ4RsjMpzLJy80ln4O83KalMckTvivDSQM=;
        b=bgfr5yf80B+XYew1eaq9zJsJpp0QUrRvu3uVjH2Q/OnkEcU+D3NWjuM50M+kXqUP2S
         fy1XWpoRkamNO/KTNoV/tOrjAnY93+nlbfVgxZpa3BEJYZxh6AN6P6aZ2tZivUam03l1
         aR7U8pdb1s/pftaIIndlyVdbXw67RMyE8Kou4ig/L2hu/3BSLBCa1y430p+J08uQl3yQ
         cz61Iih88pQ5LY8o89ob0F6sPKtpCNbfANjmA4PsENF/7JfussRTZYOeZE4SorPn7u8P
         bDbUpIxDqUqH/0yizQmYttBoblAVfTdG0L1cWqVJ34YeexYoULcaS0AiludUJL8ZMFzy
         Utrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797343288; x=1797948088;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=rEI2nFli2RQ4RsjMpzLJy80ln4O83KalMckTvivDSQM=;
        b=sLH8/K1q5BLyuRp4maO3edD+jos/At/o0CEV4k5A9abF5r84aHCaTRqjsYY/SgJC1Y
         PavVPLcXiqA+MrEPjnlZaRJUFbVuSC926KdrQogRyQ/LBA1VreBq6/vBVZJZgEdxEoQZ
         ip1Azjoer4TN9jAiC7mPmfu9aY6I4cSgSOV/nTzPj7mLGK70gwWl/1/jewWF4HjdXXHX
         u5trnxmV5I6xuV9Ry57n4MmsnufPV0Rd22cor0ypGDA1wQWax/Kc0cyNGGqERXWyW/yb
         B77qgxo8nsNA3NRi6fRWPJBkm8B8TRsKk7Lb3Fv3FIQmRUatNlJksZr8pnQ4qzk/1gJC
         C/lw==
X-Forwarded-Encrypted: i=1; AL+hErERvCqZrkGgXTFbqIWK6ENzx10esu6uOzBMnDq6plURWtXt39/C0X1lD6KRpz7RJ4sewzRsFRV/zt91@vger.kernel.org
X-Gm-Message-State: AB4q+uFYpKR3nYT3Sg9JRhi6o3/d3798QULHKUhJ55chl1cCvzQA3PnV
	aTJ9syeQmLMgiDWSZcm83vo23k9z4ORErdmpyIBor+EFdlH0lN+j+3j9TTdAq3IRJVnqgNzYFmR
	aUgbN3USKZLCVt3zvwrKMO93xOaCOjrco9L/I7C/jhQaAb3yIPGuiJdgC3kAlQ6LP
X-Gm-Gg: AZFdTZd0lhPjtn/qPBl4faciCeAYoWLXQJyIKCKfG/746YWx7i8QUiuxtJa4Vwgv2xs
	CETubut7yYJiR6+cfWKEUnApqevCyvPmTg5+LA35t11JgQYCrZPeBHNSD7HCeVunYQ3CcWhNK8R
	QSYxAZeTt6rwsGPOwdV/Jf7dinEmFoDqIxhZzUXG0WSxA2DbOjobXgMldD6gtWTXjCgoCGRAsw5
	LWIE1bNcW0fpThE+dubKXml6lgsg7u4f1uJBF4FV2TeuRAT8lSZd6Tovoa2gr0FVRXCOOHrzB15
	w1ZlvzXEmBIo7jNF8MZyk1QhjI8TmYr6536zVf6+C6BScNmC2MQGzF7/daU+0jtl1Wt4B0ymTUW
	PVtAdWDQ87DknIvtM+PidDetq1PazdN/+AJ9Mvk1DWz+P/sorVdS7PKNdN+5r3Qnq6nDHMe+nDr
	UcxotS3iOjIxxpszhKksVfSQ4rla/KVy0EcVw7EuJRHRtOT/NfbB85Cgh8up1ybauuKWg7pvVn
X-Received: by 2002:a67:e7cc:0:b0:7db:2856:2dcc with SMTP id ada2fe7eead31-7db8e19650dmr4958934137.27.1797343288259;
        Tue, 15 Dec 2026 06:01:28 -0800 (PST)
X-Received: by 2002:a67:e7cc:0:b0:7db:2856:2dcc with SMTP id ada2fe7eead31-7db8e19650dmr4958869137.27.1797343287733;
        Tue, 15 Dec 2026 06:01:27 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54040022fsm492499e87.38.2026.12.15.06.01.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 06:01:26 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH 0/3] media: i2c: ov7251: fixes for Qualcomm RB3
Date: Tue, 15 Dec 2026 16:01:16 +0200
Message-Id: <20261215-ov7251-fixes-v1-0-b7811cf701f2@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACxIIWsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0NT3fwycyNTQ920zIrUYt3UJEuLFIsUE4vUJEMloJaColSwBFBHdCy
 EX1yalJWaXAIyQ6m2FgD82MoZcAAAAA==
X-Change-ID: 20261215-ov7251-fixes-eb98d8d48eb1
To: Sakari Ailus <sakari.ailus@linux.intel.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Todor Tomov <todor.too@gmail.com>, Jacopo Mondi <jacopo@jmondi.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Mauro Carvalho Chehab <mchehab+samsung@kernel.org>,
        linux-media@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1732;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=5bQiJs4A60SpFSgv1/8D1/NYBwrxPoGpyLkwnL0CmfY=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIUgy5jRqhoaBIS6Cdwpm/tLJtAgwkjbBSfjh9
 Ju7tjzEM9SJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayFIMgAKCRCLPIo+Aiko
 1SFHB/48KgVbCF9VjFGXtO1IRzQjmS7GNuAfi9LtocSzy9zft1adJ6RTWiNpPkOfmvXjKFwXHCf
 1tP+EcZcxudR5uAop08yhwjspFU9m4xxeyayiGuTBo8XGPxWKziGFNrKi/fpshapDE3MC9y23pn
 7Gboku7s7UC6/pgzkuPc56nvEItspITgrwope39b4vITj0vBltAz89xPmaShycngwn+Mm4RFHD1
 u65wGv9EukRElEG/Ow5e6gjF3JGWwubAunUZP8544bhUBJQk+Z1gDt5SFvTAvxNx75uRZ8zP5VJ
 aUverazCgDKTJs/lEMWlHA1OOMiH2bfpeLlB26rFWCVfBj17
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfX2kPoysR8NKuv
 sRmIO6fQbJv+nxB3ayu2N8CEzYV1/LCDa2DdS8EwzUBsvMxfW06BLkDO0WOyMrCAa6rIgRwbs65
 8CqZ4O3OMsTkghtgFDT0fECyOZTM8PA=
X-Proofpoint-GUID: Tf9Ivr3yOkkHMl7nEZiaCZAvyTy3Uqfr
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b214839 cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=EUspDBNiAAAA:8
 a=1KfNZqqYsQUW0r3p3VcA:9 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-ORIG-GUID: Tf9Ivr3yOkkHMl7nEZiaCZAvyTy3Uqfr
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1NSBTYWx0ZWRfXxSI7OipU51xr
 XiLzVFRR9hHiDx+9tEvKHfXGFs8ewPZ3xjXJGpVC7BK2+2sLpaAycekR93CwWTrzkgxllnbs3lJ
 x4EGX12fA0CzEQ7PkMGAzdm1Sz/WWO0NatFo/vX5cJZis1AB6EdCePPFk+kLaMw088WPgrIgOLD
 JpUOVsyJaN3Ziw7oYaIkjebprgZ2M9wHESEy1/OwHj4AUENwSxuAK6uOZVwjobRprjpEHR+jvXR
 9zV0/4pdohdtdHmnvMjUOhUM826d2A0b1RnB/qnP7U83H/3cT0Xl2sVrGab82aAdlMpy73qyYrW
 A/mff1aeNRdmwvRoAzfGFKIROGLXErQHWvsBVT2kjxKRETNWIO6Q6cqqfoZc9irSfombGsvaDH0
 VtNbkcHnR2HHTzsSYidQC0/88XTQohGUNCmhxrd1y2rx12C6Ijm26KRfXn42e3pYSeOrqZ+ZMHz
 tGOP6jhaaDQ9kEGyGOQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150055

The OV7251 tracking camera on the navigation mezzanine of Qualcomm RB3
doesn't work with the mainline driver. With the 24 MHz clock of the
board the data lane runs faster than the advertised 240 MHz link
frequency, so the CSI-2 receiver gets no frames. Once frames arrive,
libcamera still refuses the sensor, as the driver exposes its analogue
gain as V4L2_CID_GAIN. The last patch describes the camera again.

I could test the PLL change only on RB3. There, clocking the sensor at
19.2 MHz with the existing 19.2 MHz settings also gives frames, which
agrees with the new multiplier for 24 MHz. It would still be good to
hear from anybody with another board that clocks the OV7251 at 24 MHz.
The second patch renames a control, so applications that set
V4L2_CID_GAIN on this sensor have to switch to V4L2_CID_ANALOGUE_GAIN.

On SDM845 only the CSID-lite receives data from CSIPHY3, so the camera
streams through msm_csid2. libcamera links it to msm_csid0 and still
gets no frames; that is a CAMSS or libcamera issue outside of this
series.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Dmitry Baryshkov (3):
      media: i2c: ov7251: fix the 240 MHz link frequency with a 24 MHz clock
      media: i2c: ov7251: expose the gain as analogue gain
      arm64: dts: qcom: sdm845-db845c-navigation-mezzanine: add the OV7251 camera

 .../qcom/sdm845-db845c-navigation-mezzanine.dtso   | 40 ++++++++++++++++++++++
 drivers/media/i2c/ov7251.c                         |  6 ++--
 2 files changed, 43 insertions(+), 3 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261215-ov7251-fixes-eb98d8d48eb1

Best regards,
--  
With best wishes
Dmitry

