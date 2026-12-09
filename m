Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796808581;
	b=ylFIuui32neMYw8KDEfqcD/g9XgNDPW1yxin9OOj68Irq3C6CHKZ2pEfHOe1Sph8BzNj
	 Tiz8iI695sGtaMtVFIpy8QNHdrdxbZiKDAFzNzmGkNE8kuOUcWdSSobNiewhZ4t506ekW
	 6jf3el15el8M6DNN1zTsU1AkLU4K/zogwXD5rqPmjXVRoHh4YPHhS9akerkVTvno/DsNs
	 qtxNLkvRcf9GhwzFRq5h1CEYyEuy0KDJhhjLLbLN+hlQRmsVB2ovFVpNvPBwAg7N12LlF
	 ArHNCPX4qnLJUr7tuDSQkmq+pvdQKPybKJgy7oa6TyVdI/OC1T5ZR8MtmncVFuc1XYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796808581;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BIrMTfyIonOmY1GNvBcsxJZZMZU4zQSdH0XcMZTdSWQ=;
	b=jfHtiU38FSApOpoqM3mctUOHpnhwa/j9x9OnOL1/wYWi56TxoX3wXWlnv1mK68lqfGiu
	 STDrZ5DFsgCspRv09rCZedCACFhDd5Q7u5Ti7zP7pinvq5SIc7e6OONtG7AVMCShZwGCH
	 tazSV5lVjbY9HwEc1eGjQYV77S+5dz6AjGETNxvV7rt6OukDisxDtlT9DP/8GibXbZ5Rl
	 XvaYoNHi3Z2LgxI8GpYD1i4rJMoU0KmMXGnaZb7hUpbzYdGHUEOO+rwghzeLhWO9vogqm
	 mk0DNHzbTAsoXxGd8VQ/vxkSnSkeDsRKxavu7bZ8LTl5h6QNGyIeJcmbn4WmfX6g7/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kzmz8+Wr;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gfSD3fUB;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E922606A32D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 09:29:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E922606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kzmz8+Wr;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gfSD3fUB
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B97aRSm3334523
	for <devicetree@vger.kernel.org>; Wed, 9 Dec 2026 09:29:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	BIrMTfyIonOmY1GNvBcsxJZZMZU4zQSdH0XcMZTdSWQ=; b=kzmz8+WrCFwtHrbj
	Y4YtO/+god6i0boVK104HG+4DQRA3SfOIIt1FgAIO1ZrnEnDsh6q7PpgAkw8eq4b
	F5ZT7oD7WVSlhA5/nKY1ZOm2muC9iJ4lkDvgBlzbJ/NS2w42hsM1eER+Jyed1Wkf
	5tTityE+pweUcL/e4/HQonhpc0VRNKNo+aEeHT7hU9lYGgrdyCKXq1AUftB/2Lr5
	kxcF0DwZzvH+pq0RbdDhb9kqMkcMI1adQVCKV8x+SLLOiHq0g/CVvrxr62Mn8A7X
	sBfcVIR5U6fx7dQrKJSlnle/Bx5SPCFzpJxLF/CVyBfQi5O5eF/o90puXnulWC3e
	s5Dm9w==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jerf22n2g-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 09:29:40 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f1a5506329so11859705ad.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 01:29:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796808579; x=1797413379; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BIrMTfyIonOmY1GNvBcsxJZZMZU4zQSdH0XcMZTdSWQ=;
        b=gfSD3fUBmoqTGEMtjzW+JRwVR/UGBNBPATAWgOX2VMz2BvLD3M2ax193r2eGjEq2eo
         NO40dcAAQv0eeazv7v1lSVx0R3Cs/uqQ4SIOr+iXDJ6kAEoWGgxORfeeL3cbinbVam7G
         1JtFv8TtCdx2Bpcs/QOoy17E3/UZoB2bOI8l4zdGu/iLnjFYjjLtrefx1DTIB97ZCTdO
         juPS9W6aN8rvN00cUkkH+V/zvTWhlCxYs5ydS6MKc9mg/z0djX3plAhun4CrCBDDi/Jp
         hl0xfxhCSXu6pKJz6etYXldSdwWuvnCemPDIaXJCew8GyvxqDgGBlpHBflFbwq6BiArq
         v4sQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796808579; x=1797413379;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BIrMTfyIonOmY1GNvBcsxJZZMZU4zQSdH0XcMZTdSWQ=;
        b=mhqytOw+BMLH8JUiBlPH0ZGPgppxfKgNgdGwtCcRJVp94ymY4rc7VNui7prTtXm1CR
         4LV3un+w6OpJ2Pu9lWK4ohWcZRVQF3fIT7EogJOoICcoVWwMwFiGY+0MEeb1qUlbSvWB
         lwqPt7UO5mwQKZPDj8hBvh/eySIM/W+6BS4GJE+kaPSkSC76MktevGWi868Avf2xmsEu
         2pen1CCRFdw7+Nh+QwI19m4ol6dOLqLeKy5XDCnyrXtKkhF/+pHP8RdEgN+WLOEGtK0e
         vbcRSDzja1M+uU9aT7slk1Dtwr2CcGKKxxQqSdOZkOZpUNGBl5E6F4R7ZxG+U7mylmqo
         Dpyw==
X-Forwarded-Encrypted: i=1; AL+hErHx4pN3NiWCmc5gyZ+PkRB3Fjew6whD77MZ+Mj8HwX2B5Sy3NespFrfzfahBDrIIft+2RbiaL0Db/j0@vger.kernel.org
X-Gm-Message-State: AB4q+uGPoxg4smW9+/b+nXI/XU6Ye5FTvyLuB9wLgmpMdIbn9dLIoSMM
	R2rf/+dV1vWRikMOy4kYb5WvkrqRWJGch5q9OoiDc5wVXaDeCt3XkaDgBdzg/yzvVgXs1dH/wD6
	9WqmYFn0w5Pn9U46ay1RB0zzgL9G0gNB+PaTQEKfdJraEDSxPu9k25WPMZrvI85DG
X-Gm-Gg: AZFdTZdXusEdzV4mJQbcsD0FrTpyr7YUhWL/xkuxFhpG+fmEcZ+xVWUhCrkzy1SMbtW
	Sjd3XokMjJfJlmdN9lFuhEHBVpCcSkQCc2AUwKqm5+qY+ZFIyiPfYrffGo9/mghazPc/aliGwE+
	Bq+qBZVaiBorzE+XBbvWri0pqLU1LVXx0LXuZ1PnoPK99Az7FbsOiNpZbRuFdrRkSapfgcPOfDZ
	M1H1XmcIcu/d2g8xVD47TdatLP/TN5+KBEgQZv/lWDrXog7fTMmYC+X0A7yw5r08k6UU9/nw0br
	AumSt3FfMB1UnW/NAwZKWS6mE5AbdeP5aMdHlWcaxsXMuNkRAq1Q9S6MO0FgZ2ka/67Q/c7TQwR
	CS5p2rt/wvDxRkEiI8G4r+OVbBMunnrqo97j/3VCFCJ4qlV/O95NnduFIqMKRC2jxHjHt4a+pHR
	v/r6A=
X-Received: by 2002:a17:903:3bc8:b0:2ed:662:e485 with SMTP id d9443c01a7336-2f42c34e718mr17047185ad.2.1796808579358;
        Wed, 09 Dec 2026 01:29:39 -0800 (PST)
X-Received: by 2002:a17:903:3bc8:b0:2ed:662:e485 with SMTP id d9443c01a7336-2f42c34e718mr17046825ad.2.1796808578850;
        Wed, 09 Dec 2026 01:29:38 -0800 (PST)
Received: from hu-gkohli-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3f6d84sm12161715ad.58.2026.12.09.01.29.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 01:29:38 -0800 (PST)
From: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
Date: Wed, 09 Dec 2026 14:57:32 +0530
Subject: [PATCH v4 3/6] dt-bindings: thermal: qcom-tsens: document qcm6490
 tsens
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
Message-Id: <20261209-thermal_bin-v4-3-5edbbcddbca1@oss.qualcomm.com>
References: <20261209-thermal_bin-v4-0-5edbbcddbca1@oss.qualcomm.com>
In-Reply-To: <20261209-thermal_bin-v4-0-5edbbcddbca1@oss.qualcomm.com>
To: "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Zhang Rui <rui.zhang@intel.com>, Lukasz Luba <lukasz.luba@arm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>, Amit Kucheria <amitk@kernel.org>,
        Thara Gopinath <thara.gopinath@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-arm-msm@vger.kernel.org,
        Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>,
        Amit Kucheria <amit.kucheria@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796808552; l=1843;
 i=gaurav.kohli@oss.qualcomm.com; s=20260302; h=from:subject:message-id;
 bh=vwYmeuoZ5lHmVqk80h0qWG19XZnP39VU8XyF/LOm3ZI=;
 b=4oGNPBMKrcQyxRH7lFOqFHy+1yQfwmXYVWphNfmSjP5KsrdbqXsGINHiIuw7fUvt0iRqaVJ3F
 6ghXh1Y3BslB39Irtfg1lDtZL5YuNcnfmM+KQx4xPDAJ/Dh8FdBMutD
X-Developer-Key: i=gaurav.kohli@oss.qualcomm.com; a=ed25519;
 pk=IdNsqe8rWsF6dbpGHfwPEH9zM0nbOdRH72HxUT9qPak=
X-Proofpoint-GUID: pCWoJnGZaqflvN0Fcfxu9DdEUY2E5P_z
X-Authority-Analysis: v=2.4 cv=CdOdd7rl c=1 sm=1 tr=0 ts=6b191f84 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=EUspDBNiAAAA:8 a=VzBDfsQTI6wPN1YFWBEA:9 a=QEXdDO2ut3YA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: pCWoJnGZaqflvN0Fcfxu9DdEUY2E5P_z
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX8ZaY/vdp/ZzI
 r5ieTBzdC3II4/IJQkiUm03dJhXWFkkDsrL8ADnArwFBb6xnMuGhAZvCKBAKphXPMRBYhU0cRaw
 cVeBStTs/EpY+TxX1j6gqzEj9AjtIpzrnLSNLA2veGu+Tpn+AaI+pgE0Ko8FLZAj1siFoQUsqoS
 vk0sveRtnEL/yj00smhJ2UFM1M5svZOr9lpk4C5GHEkBgDVuZWd7bu7kE/sOXHrvdiU3W6ekpLD
 6JUpT87qyGiC0+umT7LT8k3lzcrOloK4axgQRX1rMbrWxKcl17BT3yrZ4oNgRERTvPQXqOlUKoW
 CINVQifZzXMEL+dhw/rQoz1mrqqZ5Ao6mCgL2oUxQhxNL1J0S4Yi4rCRNC/w18LnXr3derSHioU
 hFIEHKXqWqPDXTZWpwltkGOJxU3bSoElDpCQV4xNHBFQix7SKFmJTJ9+ORXUMeMMbP/SvgbMDn1
 adf+FetiYK56E4tvlag==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDAzNCBTYWx0ZWRfX5spvCjKK96JL
 flkLfVNE6Hs9bi4/GLVMCTrAcfVrvRtHFlVxlKNOH74W45lrCAdKrFEL224ocxSowX3RtkQWYUg
 5JxSVMqwXwiXn6N4y08MjMMhrLdgiBo=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-08_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 adultscore=0 spamscore=0 priorityscore=1501
 clxscore=1015 malwarescore=0 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090034

From: Amit Kucheria <amit.kucheria@oss.qualcomm.com>

QCM6490 uses a tsens-v2 IP block and supports hardware-binned critical
trip points. Add its compatible to the tsens-v2 enum.

SoCs that support hardware-bin critical trips read their manufacturing
bin from qfprom fuse cells rather than the usual calibration cells: a
single "i-temp" bit on hamoa/purwa-class parts, and a "jtag-id"/
"feat-id" pair on sc7280/qcm6490. Extend nvmem-cell-names with two
oneOf branches so these fuse-cell names validate.

Signed-off-by: Amit Kucheria <amit.kucheria@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Gaurav Kohli <gaurav.kohli@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/thermal/qcom-tsens.yaml | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
index c78074fbcecf..e72d6b8b657b 100644
--- a/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
+++ b/Documentation/devicetree/bindings/thermal/qcom-tsens.yaml
@@ -66,6 +66,7 @@ properties:
               - qcom,msm8996-tsens
               - qcom,msm8998-tsens
               - qcom,qcm2290-tsens
+              - qcom,qcm6490-tsens
               - qcom,qcs8300-tsens
               - qcom,qcs615-tsens
               - qcom,sa8255p-tsens
@@ -245,6 +246,13 @@ properties:
           - pattern: '^tsens_sens[0-9]+_off$'
           - pattern: '^tsens_sens[0-9]+_off$'
           - pattern: '^tsens_sens[0-9]+_off$'
+        # hardware-binning fuse cells: a single i-temp bit
+      - items:
+          - const: i-temp
+        # hardware-binning fuse cells: jtag-id and feature-id
+      - items:
+          - const: jtag-id
+          - const: feat-id
 
   "#qcom,sensors":
     description:

-- 
2.34.1

