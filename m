Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797404875;
	b=ecmSMDi1vhjep6NZQIFF52523w4xqIf8qfXAb8251FtahpOOmiMdoOKMINER4yv9Y9Ho
	 9q/0yQSYt43hvFK7lJFNo8AzxG0JzFDl06ptJ2z+CSOjuWbLgd2+4PI5ia9qCa4CvIP/V
	 e03PW2S9KdT3vVYHkVCrmcFtVojoe5ri2EGkYxHRdR0BqpG8WEgapohqkGJNjADB1XVaH
	 EYdLlnbG/7sjvw4Y5/98wc+6cZdx+NTmswAtz1ED4utNmzYjY9EcVBUgvdo8Waot43jGZ
	 uT6AUqIeW4lyJuf69jvqaXJetPtKxyMpt69+HHbwjqi01bNzBQc3v/CVhFO1w6XgSBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797404875;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=4c7/P9pW6y14mroApsP5EAUTu7+kDQTNoH+6PVO3Y+A=;
	b=pGf8Cl5iCZqQPQwCA6sF9f9mX7yBZTs7roBhhvyQZUjZJ+vUJInDb9tb7sSEL4JjLdGQ
	 osUef3pfdY+ziwT5WuE7Gm34RelP2Ftkw7l2dy2krBZm90/Q4PquU8e3GPWUMRr4Sutwm
	 iXtXflUj5JBN+QgMABRlkGkNM/lwqAfkfj9vWGPsEid811S+9x1aATFPn2bMpoMegEfaF
	 2i3UwxVkluMYYLL7DcPmB9oHtHJ3Nv96gPbaEk7F3S85u7Gh2TsK5U595oZuyGEhSiBnP
	 R+0BOFejBRhqsP83vX9JKHqO1W9HWE/nKo/0b04q9HP65rajhbMixyx+ENECwbTL6hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="FFbmGO/C";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gZ+4ayqb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D66AA606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:07:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D66AA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FFbmGO/C;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gZ+4ayqb
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1b3Fi977897
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:07:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=4c7/P9pW6y14mroApsP5EA
	UTu7+kDQTNoH+6PVO3Y+A=; b=FFbmGO/CjS2op1Q2QqHnOhV9BN6j8DY8+SnLj0
	GX4yQFKuPTKff4ovtQ5/XaiHi/I73VWWU5r4YZ/iWHurP3YptmBuLRSggv5EImpP
	a89iT3oN+PjwphCS3r4Vd1LxdqEvJWcbXRlMLrE2ugszoRJfFbLLPL9HTuEw5vVC
	wJMx7pHqxGtABq44eYQO3Ogy65H6CWzIRB2Lu1B/+MxnLAHAhXdG+BzQpsCr4Qhv
	FW+GfmHX/++VEUx8q0u7/ocqvJAK8mNJA2UOZlD8uqXQkxKybD4rBMDNoAE3B0BU
	9nOQ8KsYtlxrghZKhU4m0Igl8h1uQ/deWuHvIa5UGEjipeLw==
Received: from mail-dy1-f199.google.com (mail-dy1-f199.google.com [74.125.82.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkbn529f7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:07:53 +0000 (GMT)
Received: by mail-dy1-f199.google.com with SMTP id 5a478bee46e88-38a489564e1so1291953eec.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:07:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797404873; x=1798009673; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=4c7/P9pW6y14mroApsP5EAUTu7+kDQTNoH+6PVO3Y+A=;
        b=gZ+4ayqb0oekrvqE+kJ6LGHGxsIQtdIu0yNqPfSbHPohYte9Ptvg6Nloycq3PExMm0
         92FPbOBnDdD7jCKyYoc0Jl9Gm5ZRgw4Z1hlRYzuRGxCm3IJq75NC+no07TbDxN360g2T
         l2OZ7iT+/bvbtYdxdMJRT+qTk38ib4+Ty9feIHxAehgIWORhED+srKh8trWHsitPWcYC
         swLuLbkNQgXYRBcAJAqM7XVzWwvH0mb52nTsexN0wSDi04+8PgPQe8frUXxz6PhvMHnf
         nVoODRbFYdhJAryLXkCwyaircDH0U6D3UHpDjfUP+dKJj8PjAaaEzQUpTJ/e05QRbSx2
         LINQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797404873; x=1798009673;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=4c7/P9pW6y14mroApsP5EAUTu7+kDQTNoH+6PVO3Y+A=;
        b=Z5rzac6AHdDwVHDUCvRSB9+1EzI32mK3wMUgVOncXVhRXUaXB8GPhZq3VgWrIPoGQ9
         KxfJKhHVYeeOsWTV1eT7Uj1bfyqRValGXzKJF9l6QSCnx8s1q5LjxB19n/CNcDFQ1aah
         Xgkauj77grgVKlwlBHraCu4JwFp5v9gs5q7BC3Nt77v+eAATfCJIxK69z1WmNlN1gYNJ
         liD/Gy02I2y29XLU6P2SdTRtH+JksUJ1RohOVxKaT273bj1iiu3knMK7f03Oxx+8i+RN
         abGpCD6z9MO0LgpfxblLCVvHtmbClc/6whhhADXpKkS8Y/RfPqg5TT4Smy9aBHG+avXD
         vzqA==
X-Forwarded-Encrypted: i=1; AL+hErHkmwoAqkwx6XmYoVJGifGQQmhaw7i9NJTIenqK+EDkHl2yBVA7VJijeU6aP1SzpEPTf5thTvAZ+mj0@vger.kernel.org
X-Gm-Message-State: AB4q+uHlD6OpXBny1bshA/nSnq84DpSW+ANhUpEzLOD4+NKnhoVU6b7y
	fJRYoZXvA6wjekv+WOMK66vf7ggydttpAKLG4FywFSqurSnWDeCAy8tXMIs6/bI1rr+Y5fm+LIQ
	g98lR2PIvvRZEgzllYhg1XHfITjsAovm2CMnNrXCOCH2Odf30kFO3PIaNXQl2uzVn
X-Gm-Gg: AZFdTZdc8XoT4Wo7wwLKobzcEREY4HTRBHa/liobL+kNwBWxSTrN87nxFkCNGbeLRxi
	KDXVCkSFUy/oZ4DkHkiDssSKgg/2uSZ64e8lyqiwSw6TSFKgOK7sAvgfzBpOj36tcsKuivDfJr8
	xptss+xCjWWyr13uYgt7z8cd6untw6hi2JjSpxTZqA6DxeBxPlc7XtR/sai4qGEii8cci8BKQC8
	4eECKVL6AIPrZ40OaN7+aqMlASYXtqr8g1H5iVSomXFM70/1Z6e2WMNFjlx6i69EYo3XrwEEHwr
	WLLQ/0uAbHrC9QbmAgAbCPZx6DwOJKb5//ygVsHHN29oA6V/rsoxXUJp/CGrfKoL2qV18l8MWjz
	cwfuRDp1QoWyzJeccdmFtqbY+3UHA6/Ui69XdtyhW45OjlwTNu0ybCd+OV/o1E1gck1stk82Q2V
	wHVCmlaIYComBOmMDPWbKfP/CjncQ18JFF8MH2ao6PhHggM7c=
X-Received: by 2002:a05:7300:2207:b0:378:1191:43ca with SMTP id 5a478bee46e88-38a57695fefmr1638923eec.18.1797404873175;
        Tue, 15 Dec 2026 23:07:53 -0800 (PST)
X-Received: by 2002:a05:7300:2207:b0:378:1191:43ca with SMTP id 5a478bee46e88-38a57695fefmr1638896eec.18.1797404872729;
        Tue, 15 Dec 2026 23:07:52 -0800 (PST)
Received: from hu-ggarmidi-lv.qualcomm.com (Global_NAT1.qualcomm.com. [129.46.96.20])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a5a05ec8dsm1948721eec.21.2026.12.15.23.07.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:07:52 -0800 (PST)
From: Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>
Subject: [PATCH v2 0/2] Add Embedded USB Debugger support for Glymur
Date: Tue, 15 Dec 2026 23:07:45 -0800
Message-Id: <20261215-glymur-eud-support-v2-0-74c7dcad717c@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAME4ImsC/22Nyw6CMBREf4XctSVtw0Nc8R+GBZZbqAGKvZRIC
 P9uQZduJjnJzJwNCJ1Bglu0gcPFkLFjAHmJQHX12CIzTWCQXGZC8itr+3XwjqFvGPlpsm5mmdJ
 KZLrOdZ5AGE4OtXmfp/fqy+QfT1Tz8XQ0OkOzdetpXcTR+wlE+k+wCMYZJqnQUumi4UVpieKXr
 3tlhyEOAdW+7x9uAadOzQAAAA==
X-Change-ID: 20261208-glymur-eud-support-6cfc16fa7f74
To: Souradeep Chowdhury <quic_schowdhu@quicinc.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Elson Serrao <elson.serrao@oss.qualcomm.com>,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>
Cc: Sibi Sankar <sibi.sankar@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797404871; l=1955;
 i=gopikrishna.garmidi@oss.qualcomm.com; s=20260102;
 h=from:subject:message-id; bh=/7GPhby4pbtK2sVWL8fWcxX6dXgq2aOma6ihx7sSe6Q=;
 b=gkwfQiRELeIdxDEptgkDwfGy9pxe2PLkQcd/CdDo9zQAfqXr41bEKVrdA+3vt47YvOVO7sKZh
 EEKgJrzw9dMBNbHUT6DQTyDIh+gouCplKjSgeIlmdyH/jDwb/esa2mG
X-Developer-Key: i=gopikrishna.garmidi@oss.qualcomm.com; a=ed25519;
 pk=TkSjNEhrfsj90i3wkABTZtAjLNr2cfYsujaTvyOIDsE=
X-Proofpoint-GUID: XSLoUjrDR3yEKszLrStJ3FZmrVixQutJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAyOCBTYWx0ZWRfX+I3PdbjQ0jTt
 5ckEOPaAyiy7BRVmrirrBuY9042qiJQCHvyDlcXD+04Cjsk9H/rOx5cSbQGhjlIbSlsk/uTmak9
 akkR4+7OSbsXOIR7pjzBRsYFMLgWvKU=
X-Authority-Analysis: v=2.4 cv=YJsKWhGx c=1 sm=1 tr=0 ts=6b2238ca cx=c_pps
 a=cFYjgdjTJScbgFmBucgdfQ==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=pcW7YbmflD1K6wwtiAkA:9 a=QEXdDO2ut3YA:10
 a=scEy_gLbYbu1JhEsrz4S:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAyOCBTYWx0ZWRfX0DgJKEyi+6kk
 ZhhwicHsfpRD/YGTNGFz9EpEJWQlyKa/Vkg0z1FuxDZjAzoKwNtgXYDXEsmLELDozuVZxRT2fzs
 qnESes+gdDlSfXa6gnqFot3KCqYmlt16kYN2cFzQxOIkFBMvwUIhSTFyjtvzJEXLRi64pEVQzQp
 3O4nglqYxSwtOMzBj5FHxTGjh2gJ8I/ukArsYj+P8qnQIZaWJgadgbYFcN7ImeGCcAqwyNyY9hK
 vkaDXcLcmslh31GEesYW52j3XMSV032qUebNduVgXwQrfHfFpSCqWijrvGkUXsGoiipSYfeLQKl
 37+hFavIq50vApCZNgeA5HJqbrmgvhyqSxm+aSR+XlV19eiXHigyvEJxABu+bpLG4NtPBwuHf+Y
 qwnZb8uSA3QnqLQ+LF9iKIWA6hzAkOTzcbdmlK2GU/dZNBUGrI7PvFPOcQEpY48xjMzpEBJWN6o
 f2qjBQdTLfWj/UTWF2w==
X-Proofpoint-ORIG-GUID: XSLoUjrDR3yEKszLrStJ3FZmrVixQutJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 suspectscore=0 malwarescore=0
 phishscore=0 bulkscore=0 clxscore=1015 impostorscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160028

Add Embedded USB Debugger support for Glymur.

The EUD sits on the primary high-speed UTMI path of USB0 and allows the
SoC to be debugged over the USB-C port.

The series adds the Glymur EUD compatible to the binding, describes the
EUD block in the Glymur SoC DTSI, and routes the USB0 Type-C connector
of the Glymur CRD and of the Glymur and Mahua laptop boards through the
EUD instead of directly to the DWC3 high-speed endpoint.

---
Changes in v2:
- keep the EUD node disabled in glymur.dtsi and enable it
  only on the boards that route their connector through it, since
  the probe fails on the QCBs where usb_0 is disabled (Sashiko)
- drop the unused eud0 label (Konrad)
- Patch 2: collect Reviewed-by from Konrad
- Link to v1: https://patch.msgid.link/20261215-glymur-eud-support-v1-0-e451f2cf9d09@oss.qualcomm.com

---
Gopikrishna Garmidi (2):
      dt-bindings: soc: qcom: eud: Add Glymur EUD compatible
      arm64: dts: qcom: glymur: Add EUD node and route USB connector through it

 .../devicetree/bindings/soc/qcom/qcom,eud.yaml     | 15 +++++++++
 .../boot/dts/qcom/glymur-asus-ascent-qn10.dts      | 14 +++++---
 .../dts/qcom/glymur-asus-zenbook-a14-ux3407na.dts  | 14 +++++---
 .../dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dts  | 14 +++++---
 arch/arm64/boot/dts/qcom/glymur-crd.dtsi           | 14 +++++---
 .../boot/dts/qcom/glymur-hp-elitebook-x-g2q.dts    | 14 +++++---
 .../dts/qcom/glymur-hp-omnibook-ultra-kg0xxx.dts   | 14 +++++---
 .../boot/dts/qcom/glymur-lenovo-yoga-slim7x.dts    | 14 +++++---
 arch/arm64/boot/dts/qcom/glymur.dtsi               | 38 ++++++++++++++++++++++
 .../qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dts   | 14 +++++---
 10 files changed, 125 insertions(+), 40 deletions(-)
---
base-commit: 18bc3012f24ca15c0650f707cbaf55e49d3d64f8
change-id: 20261208-glymur-eud-support-6cfc16fa7f74

Best regards,
--  
Gopikrishna Garmidi <gopikrishna.garmidi@oss.qualcomm.com>

