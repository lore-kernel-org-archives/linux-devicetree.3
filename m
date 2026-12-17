Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797496056;
	b=Dyf1SMGuxvapGVVWQFjHpAGU6yqlhEkqPXoC8zCTOJU359tVsgnjj0oYYUNUKMMF9JWQ
	 lsvYjRJrDk/fiTD4iCcLaBE7F0T96HhskKoRQmvE8YsQ24+pwN6zUCGMPc72ruwpc08cM
	 gQe5+XiY2Ay3qFyy6JwgSvpeN57pqAM1LRsRCr5lFAfVB2efNIRA+H7sEEghDHKt4ynIB
	 6ERwlaFDZ5sEwwf8Di61CM0DaIQSf3zVDVmpddcKc/modvv5hGr93Qsohd65XLW62kWiI
	 cqkBkub7cagqkho+18AX0XeGqWn+cHq1AqWnBT2DHNfDMI0Q1TGWUlbxxomKjgp/ffA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496056;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=u8QrJbmrL9737cR5KN+rYu4CEKV8KtmQsWjrzXdwM7c=;
	b=llHl1jRMMvKQUMmxzRoxjUKPm/Jd3XI2KxQK9KE2V8xCFAQDrvX/He+Jria3cU89+lmx
	 q7Dvf6o8IqljgHZoTEAmACQ/lcVsregUiyTbS6hhKXnJmZtjKRQrORb/tV3AZY2jqlRQy
	 U9oxqyNYkBYywOM80N4PNYw3ZVrrirbjm4Fgb1WFfdhYTgfyD3qE3jSXkQlxkJZnvBJPM
	 NgUVTsPeaB1DkQmm/YzQQc73KzdrrEFCqM6o1VRN1Atag/YlkQBoJRxdd0/zg4PwkZ6lb
	 vTkNVmaQ52CDTi0lTtLvePuShdyByIsmf4uEMTowVhsz8EvC+U3eWh7GjM1KMowtQ6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FZqPamaZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PWTzPs2I;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 605EA606A32C
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:27:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 605EA606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FZqPamaZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=PWTzPs2I
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cW543571666
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:27:35 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=u8QrJbmrL9737cR5KN+rYu
	4CEKV8KtmQsWjrzXdwM7c=; b=FZqPamaZsERyVJtzij8XGEBI5HRVry6q/20eXX
	/jcUDqeevLmtjrhHTVesC6yJibh0g7M3Tv0TwdD9UQEjNl4iwv49lLTtj2P7it9B
	Smfy0mgMUoAnsSVlHcWbbg/3UFYm3mkQqfbPWhzZuPUi+q9Hq/L8t0PyGDq3Efye
	xt2Kv/PGGeok3MQI28YVolDQ5pslCKYNRSSuz1ah9rZYL+kPzdgxhl0XzXEuyi4A
	DoOTkA94QL4vHYfYR0qBeHvuLmSI+x435qly8rkjUF2Mt5cHUQlPhHvgfUGZ+YHQ
	/SiPUDfp03OsQJ2IYRXDu2I5BYnaHsHuFaMZea3vx/rqi1jA==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm01caxfp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 08:27:34 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8bfe396acb4so381539b3a.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 00:27:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797496054; x=1798100854; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=u8QrJbmrL9737cR5KN+rYu4CEKV8KtmQsWjrzXdwM7c=;
        b=PWTzPs2IYwwYtr1zitZXbSWyrkemxJ4ys2iwEDKI9rx6HCo2tG+HVxMkVhAd7Az2Pv
         WZSILHOwV71G7+YXxK0noYHHWkwleRKpwV9qUkLvhLQrY0bHgjCO6llN8C5mrhh4W5r4
         u4zwrp4qbYz0/w67zNqW02cS5qNXh5izcHvnVgMQDXm0FZVXShtEL9O47DwAdaiScRsp
         r6QzOWbHfQKwV4vPpQUg53HvRFIA3VC5Mtg87RJWmOvZqzMQOLeV2H6ocZXswevTOjNh
         xGC8qzyFKbv5tPgfhod0f1XLBFjkOQss235tX7yJn4zs7eBeGrilOUa1x4GtdrtA22PX
         GI7A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797496054; x=1798100854;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=u8QrJbmrL9737cR5KN+rYu4CEKV8KtmQsWjrzXdwM7c=;
        b=U5HZwfp40Nr2w0NAiI9TVJcu0yJrGqRhqkkEb3QzGFFs0KoRqN3ON6JazkMAtqVxRi
         cpBkoCiRSt42Q7CKiyMHId0B3mzmYkIKHiUlczLInUouBhWUAnrjyCGLEucaEuNwdCsS
         3lygsb4xd9aSg16k3+EHIAZYgLXgD+QBfi70MLyMdXRGqIM6UR7zExUN7UBHWtjeC4gg
         TAMje3jczMnytsSduEeCFmkvx9APEGI0mKzbzQLw1xooRXpt7Ybzm8cZQPwa8lFRvNru
         rD0rAIG187pnZK3ZKdawUAz5iDvsRNQU0cLtGP/xJ/X1SfuTPd/1x8RBwScDfjhKicVS
         eoMQ==
X-Gm-Message-State: AB4q+uGl+9kcYee9wO9miSMo269eWbOgOK2Bf/BlGB87Z94xlixWYaws
	mCy4JEAvM30LLnZmQnVIrx9XPeVyBzfzMduC5o0wZifJLk/f+YYznzvrQ/XS04vJT2qnDyb/fBP
	830Lfk11fw6X72c4tkvR5L/OF3ddUqIhk1hz5hcOx0XOvAXggsHXrePRBolWWM9A4
X-Gm-Gg: AZFdTZdat4mxidfV9L+M/FnvNaYtm//CNgND+UL8LP6M0lTHFO/vZYuJ1oWS1THmqDg
	Mfgl8QdUq1sYfnEQiG+bkMm/6loS3IdL6MdoEyGS6YNX1AXtOnp1F5MEA779XMLRdAakyhH30vU
	W1E4vJ+o5QCwhFqYPPxFZ6X2rnpxa6eDu0HZru3uZmONwXDJcLTTZHSYJOHjbpQrR91ffZ79PBJ
	RrW1Pe/ezB0TExtlbhM2l+dY+6dbNI5fmoYS3zaV+U7nsPAKsa8zctGCaaeM4196WcEz3+TNCtW
	3YY+mcGQwS3eXYVYSd9ZEiFvLt7x8PfhOO2FO/XFZZ2r3R556nxlbE19VxrSml4Io61JU6mBrwU
	AH5tEr8tRsEpWb7fagWPh7C+L9qAxWczqOraBC7uIESlWaFrm8hxQwgaPxvgh63kF4w7xva3C9L
	qqoDDW12p96q0RgwMk
X-Received: by 2002:a05:6a00:170b:b0:8f0:55a6:3911 with SMTP id d2e1a72fcca58-8f21022f2d5mr930785b3a.20.1797496053789;
        Thu, 17 Dec 2026 00:27:33 -0800 (PST)
X-Received: by 2002:a05:6a00:170b:b0:8f0:55a6:3911 with SMTP id d2e1a72fcca58-8f21022f2d5mr930762b3a.20.1797496053231;
        Thu, 17 Dec 2026 00:27:33 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef887666e9sm7529100b3a.22.2026.12.17.00.27.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:27:32 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Subject: [PATCH v8 0/3] nvmem: add Qualcomm EUI-48 MAC address nvmem layout
 driver
Date: Thu, 17 Dec 2026 16:27:19 +0800
Message-Id: <20261217-nvmem-byte-mask-for-split-macaddr-v8-0-fe594aaa9653@oss.qualcomm.com>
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
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAOecI2sC/43RTWrDMBAF4KsEraug0b+z6j1KFyNZatTGdmo5p
 iHk7pVTSr2oQZuBB8P3xOhGchhTyOSwu5ExzCmnoS/BPu2IP2L/FmhqSyaccQ0AjPZzFzrqrlO
 gHeYPGoeR5vMpTSV6bNuRotSNReCWKUOKcx5DTF+PjpfXn5wv7j34aYGXjWPK0zBeH4+YYdn77
 RMVfTNQRkHYaEBFsB6eh5z3nxc8+aHr9mWQpXbma1jXwLzAjY4SmWeWa7kBizVsamBRYM84GKO
 VjVpvwPIPLqMGlgVmoongGMbgcQNWa1jWwOpxYw8cm0ZYETdgvYarTqELjFw11oFE59wGbFZw3
 eeZAss2IjgZQLXiH/h+v38Dl2RhkAEDAAA=
X-Change-ID: 20261110-nvmem-byte-mask-for-split-macaddr-a4698a128057
To: Srinivas Kandagatla <srini@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        =?utf-8?q?Rafa=C5=82_Mi=C5=82ecki?= <rafal@milecki.pl>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Hongmei Xu <hongmei.xu@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797496049; l=7750;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=pxStk6kYk4R/z9BwN1UOHZeKP4BIvDCHFrBW8j9dAH4=;
 b=LYiMzQM6K6okWFjEaauuRX9FI9ssabXXgSiWlAexsnlV91xPNIpe25EjAgqsjBRH5sofmMOVG
 lHVUnEYSVm8DcrfymROdKprlUEFu1y96zfOns6j6V7/ZG4HnhMz/KGp
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-GUID: bACsdh0fmcV_DoK9-lMlSY8si4x-3eSf
X-Authority-Analysis: v=2.4 cv=LKPz05W9 c=1 sm=1 tr=0 ts=6b239cf7 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=L1zlSLLw2rqPq8kb7h8A:9
 a=B-2GPEL0hD6BTpxe:21 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfX18SUZrP8iFFb
 O7wmQ0UN3qUUPNmbrWsYIZ9Hi7JDUFJ72Rk5ubLWDQi8czPT3Bmqo4NbIgh0UzPXacy92lk7D+C
 KeHtyfRR0cwnYQsc+SezDbOLSjKta9w=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfXzYUOgp+jrYyn
 e9G+vlKsXvMruOEm7BqVT9h25fs6o5G66Z6oijbO1LfjGwP+BYv2w/EH5Av6V7jcEQ/zd17p0RE
 d2zCzILQ9mzCrze7BUSEztGjFiRg4dxVmGXatOGh8nrnaxAz9W73HMKLg7+cW9c3ulcWe88ssz3
 qtxxBdkzsBZuW0sumz/6KgSh0CeN1xmnIj3Buco+/sOLEW8S8qkpZPqSemjvg27TQY4ogR+zuwX
 4uzLv++nUvW7l1y5TqzI1TOLbkLMI/Ttf96IdV2tsLxt4kIpi1xR21ud3v7e4rZkwY/SKeNDOmA
 RjlY88juJ3yb6WtoRCqvBgPTJISaEXPx5IIa1ltcxVxzeMm5HDhB/qaY80pvlhyRxGgTyfbGVsW
 0hIbeXryIw0fwLekpvBq5PBOsQbHK2UZeemRu6fyMWYfdl0aDOE//ueKIT2r0WrNWRrmpmvmn9T
 j28Z4t/Glud8zdzCQQw==
X-Proofpoint-ORIG-GUID: bACsdh0fmcV_DoK9-lMlSY8si4x-3eSf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 lowpriorityscore=0 impostorscore=0 spamscore=0
 priorityscore=1501 phishscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170033

Qualcomm QFPROM may store EUI-48 MAC address bytes uncontiguously, for
example, bytes 0–4 and 6 of a 7-byte region, skipping byte 5 which
belongs to a different device.

This series adds an nvmem layout driver (qcom,eui-48-addr) to handle
this. Each cell node in the device tree specifies its physical eFuse
offset via reg, and a mandatory qcom,byte-mask property selects which
bytes within the span contribute to the 6-byte output MAC address. 
Selected bytes are compacted in ascending bit-index order; remaining
bytes in output are zero-filled.

An example: assume a MAC address is assembled from efuse registers
0x360d4320[31:0] (bytes 0-3), 0x360d4324[7:0] (byte 4), and
0x360d4324[23:16] (byte 6), with 0x360d4324[15:8] skipped (byte 5).
Map the efuse region as an 8-byte nvmem device and define the cell
skipping byte 5:

  efuse: efuse@360d4320 {
    compatible = "qcom,nord-qfprom", "qcom,qfprom";
    reg = <0x0 0x360d4320 0x0 0x8>;

    nvmem-layout {
      compatible = "qcom,eui-48-addr";
      #address-cells = <1>;
      #size-cells = <1>;

      eth0_mac: eth0-mac@0 {
        reg = <0x0 0x7>;
        qcom,byte-mask = <0x5f>;
      };
    };
  };

  ethernet0: ethernet@1a00000 {
    nvmem-cells = <&eth0_mac>;
    nvmem-cell-names = "mac-address";
  }

  With qcom,byte-mask = 0x5f (0101_1111), bytes 0-4 and 6 are selected
  (byte 5 is skipped), forming the 6-byte MAC address output.

Patches:
  1/3: dt-bindings: nvmem: layouts: add Qualcomm EUI-48 address layout
  2/3: nvmem: layouts: add Qualcomm EUI-48 address layout driver
  3/3: MAINTAINERS: add entry for Qualcomm EUI-48 MAC address nvmem layout driver

Signed-off-by: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
---
Changes in v8:
- driver: make qcom,byte-mask mandatory; remove the optional contiguous
  path that synthesized byte-mask from reg[1] when the property was absent
- driver: reject cells that set both qcom,byte-mask and bits
- driver: add label property support in parse_child; fall back to node
  name when absent
- dt-binding: add qcom,byte-mask to required
- dt-binding: add not: required: [qcom,byte-mask, bits] to encode
  mutual exclusion at schema level
- dt-binding: change additionalProperties to true on cell nodes to
  permit label and other standard NVMEM cell properties
- dt-binding: add second example showing a plain fixed cell alongside
  the EUI-48 layout node
- Link to v7: https://patch.msgid.link/20261216-nvmem-byte-mask-for-split-macaddr-v7-0-4dfa1b4e15d3@oss.qualcomm.com

Changes in v7:
- remove deconfig and dtsi changes as nord ethernet node is not enabled
  yet, will re-enable after nord ethernet node is enabled in later patch
- change cell unit address to @0,0 @0,1
- split cell format/parameter check and child parse into 2 separate APIs
- perform strict malformed qcom,byte-mask property and bound checks to
  avoid unexpected execution
- driver to make sure the offset is 4-byte aligned rather than strictly
  reject any reg[0] directly which is not 4-byte aligned
- Change contiguous MAC selection to read reg[1] contiguous bytes
  instead of fixed 6 bytes
- store the byte-mask info to the pointer priv directly instead of heap
  allocating memory to avoid use-after-free error
- Link to v6: https://patch.msgid.link/20261207-nvmem-byte-mask-for-split-macaddr-v6-0-a2598b14abbb@oss.qualcomm.com

Changes in v6:
- dt-bindings: rename byte-mask to qcom,byte-mask (vendor prefix required)
- dt-bindings: add minimum: 1 constraint on qcom,byte-mask
- dt-bindings: add $ref: qcom,efuse-eth-mac.yaml to nvmem-layout.yaml oneOf;
  select: false without this reference caused the schema to never be validated
- dt-bindings: update patternProperties regex to ^eth[0-9]+-mac@[0-9]+$ to
  avoid duplicate unit-address warnings
- dt-bindings: remove labels from binding example
- driver: rename byte-mask to qcom,byte-mask in of_property_read_u32
- driver: add fls(byte_mask) > reg[1] bounds check (highest referenced byte
  must not exceed declared reg span)
- defconfig: change =y to =m
- defconfig: move entry to correct savedefconfig position after
  CONFIG_NVMEM_LAYOUT_SL28_VPD
- dts: rename cell nodes from eth0-mac@0/eth1-mac@0 to eth0-mac@1/eth1-mac@2
  to avoid duplicate unit-address warnings
- dts: update byte-mask property to qcom,byte-mask
- Link to v5: https://patch.msgid.link/20261204-nvmem-byte-mask-for-split-macaddr-v5-0-13c12a99383f@oss.qualcomm.com

Changes in v5:
- Moved byte-mask handling out of the nvmem core and into a standalone
  nvmem layout driver (qcom,efuse-eth-mac) instead.
- Dropped the nvmem core byte-mask patches; the layout driver is
  self-contained and requires no core changes.
- Updated dt-binding to describe the layout node and its properties.
- Link to v4: https://patch.msgid.link/20261202-nvmem-byte-mask-for-split-macaddr-v4-0-039f1b0afeca@oss.qualcomm.com

Changes in v4:
- Add nvmem-layout eFuse node in Nord dtsi to expose EMAC0/EMAC1
  MAC address cells using the new byte-mask property
- Update cover letter usage example to use nvmem-layout style
- Link to v3: https://patch.msgid.link/20261117-nvmem-byte-mask-for-split-macaddr-v3-0-c02177658f66@oss.qualcomm.com

Changes in v3:
- Align cell->raw_len to word_size in byte-mask branch to avoid false
  unaligned error log
- Remove redundant nvmem_validate_byte_mask() call from
  nvmem_add_cells_from_dt(); validation already happens inside
  nvmem_cell_info_to_nvmem_cell_entry_nodup()
- Fix DT binding commit message: remove misleading "multiple reg
  entries" comparison
- Update cover letter description for bits property limitation
- Link to v2: https://patch.msgid.link/20261116-nvmem-byte-mask-for-split-macaddr-v2-0-96f4a0c08264@oss.qualcomm.com

Changes in v2:
- Move nvmem_validate_byte_mask() before the nbits block so byte_mask+nbits
   is rejected even when nbits is set (mutual exclusion bypass fix).
 - Run nvmem_validate_byte_mask() after fixup_dt_cell_info() in the DT path
   so the provider callback can adjust cell info before validation.
 - Set cell->raw_len = fls(byte_mask) instead of nvmem->size - cell->offset,
   limiting the physical read to only the bytes needed; avoids large
   allocations and read failures on providers with protected trailing regions
   (e.g. sec-qfprom).
 - Tighten the device-size check to ALIGN(fls(byte_mask), word_size) so
   word-alignment cannot push the read past the device end.
 - Zero-fill output bytes beyond the last selected byte with memset.
 - Simplify compaction loop guard from i < raw_len && i < 32 to i < raw_len
   since raw_len is now bounded by fls(byte_mask) <= 32.
- Link to v1: https://patch.msgid.link/20261113-nvmem-byte-mask-for-split-macaddr-v1-0-138f715f18c1@oss.qualcomm.com

---
Hongmei Xu (3):
      dt-bindings: nvmem: layouts: add Qualcomm EUI-48 address layout
      nvmem: layouts: add Qualcomm EUI-48 address layout driver
      MAINTAINERS: add entry for Qualcomm EUI-48 MAC address nvmem layout driver

 .../bindings/nvmem/layouts/nvmem-layout.yaml       |   1 +
 .../bindings/nvmem/layouts/qcom,eui-48-addr.yaml   | 137 ++++++++++++
 .../devicetree/bindings/nvmem/qcom,qfprom.yaml     |   1 +
 MAINTAINERS                                        |   6 +
 drivers/nvmem/layouts/Kconfig                      |  11 +
 drivers/nvmem/layouts/Makefile                     |   1 +
 drivers/nvmem/layouts/qcom-eui48-addr.c            | 233 +++++++++++++++++++++
 7 files changed, 390 insertions(+)
---
base-commit: d26955e57475434b59d43ba372b2a50d33d5e0ed
change-id: 20261110-nvmem-byte-mask-for-split-macaddr-a4698a128057

Best regards,
--  
Hongmei Xu <hongmei.xu@oss.qualcomm.com>

