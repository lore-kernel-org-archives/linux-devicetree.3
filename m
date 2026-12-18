Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797568009;
	b=Iz71Rs4kcbJBza32R5XwUOreiE/FDWTXFX81fXA0YZyO15QjcruWbzS1VIPfztELlAKb
	 XhOLQAVVeSDFAfJ6cr3f4nryguTvRKgBYdUBK2MOOABPMjJWmLUkLZWQHcyuUjLVVFH7w
	 o+QzsCpiOR5KMHUpKF19UV2MBgFrrOrLY80SII+1z9XinG6XHXH/BSmLSxegBEyOAhJDy
	 KA1p1SzzcsVBnFXWOiiRv9S9OXXwGtNl5MEnExUE1MZRKC0NvE/VIvIQc2Gjbifv7vpTf
	 e+iSbslS95ICDv2mrCKb2vsZWypldYJta+xd7Iw94L2SCPwL+yvlljf8/oBA8mli8mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797568009;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=i/oIqg7XJWVhDlOjhqTBPBCyTa7T0K8vbEB+J0Sw5Fg=;
	b=EyyDRpKRoNXL/ncvVQj7cqQ0JR67LspOx+dGk3cE/TvEmIBOyGWOUAik1UoED4inp21i
	 NRtLHTfRmOLayn93n21nE/73sZpI6bWgfNuuqx80cGrXNUmRW4qL8Ffmpd4KT1BGe/GKv
	 4OgF4yOZ70xaFauW3G40dyfdLK7mxw3tp9XCJDz1OwAZ2ktloQXViH/C+reS1HG26RpON
	 P7QrxS+FGY/fpes6B0JDSlGfDaSoCW/PA22ROiye/nE2HZSOBcEHSk35NJMcMEwfGl0Ck
	 Tqw1PXwDtWi+a+pUtnbNbtnJ1HrKWlKI/5Soz2eMc3Fpcbd+EdjKX29vbHuWmgGJ5uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VJiokccK;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dw93DuVg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7955C606A32E
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 04:26:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7955C606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VJiokccK;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Dw93DuVg
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI3bYdM3234053
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 04:26:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=i/oIqg7XJWVhDlOjhqTBPB
	CyTa7T0K8vbEB+J0Sw5Fg=; b=VJiokccKbTJwsD+K16FyWLQ+ITtdOre7zMI/cT
	rvZyu3hZ7VTGpk5UFruO2/zIx/H8OMa2tDWum0KjgweLDRUJFVfy0LkKUO5wUlwx
	rU3b2ux2269EcbHRb0JTacLBpvECad7x7cTcLlrAlyCn+uz/Yhjaf8V9yQXIAs6o
	mV87pcGVpCpp6eD9vvFRjKs/sVF0aFu1WeHfd2Oll7i2jAwDr6J/cAl69V4g/oUR
	AfbRIi8cf3FJPu7Ec68GAEMrbMCJegQJkhJ7lC3jqo89GlAvbXI37j2qtLM5phdS
	jYjzRArQRBGHtN6IIJgViyD2D2hGxucuKgsjqyqFo4FsnwHg==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmj90tuyq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 04:26:47 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cd0cf3b1c70so1138662a12.3
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 20:26:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797568007; x=1798172807; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=i/oIqg7XJWVhDlOjhqTBPBCyTa7T0K8vbEB+J0Sw5Fg=;
        b=Dw93DuVgkY9fVH+zPq+YHcVfdjcyleqeWUdo80nf9GaBYcWWRpZ+ftZ2dr7BKFMOBP
         UnyFS5fOzPNPpfyQPqTJJ1p9cgKc6ISGY8Hc9TUarCZ9ApA/n3e/DXNaqY+Zv/DBxXyN
         FbdfSyDFhhieb0k6SYANv11HpwfZOYyVgUWy6I4gAxZ0MJOAwpbXVwklT6HYXh51hH0z
         ouMz01+MXGHpsnKH+4zwt1465kjHYGFJHH7c9dDPOTMqWdDqK5WwrbDMgOeEmBtlABbW
         YeG2sYifmuWkbrHhYDp4tNA0pgTLmXRIs9Ta4PpRCr1oAE6LCwap4kPdlZk4LzfvT0ua
         mFBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797568007; x=1798172807;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=i/oIqg7XJWVhDlOjhqTBPBCyTa7T0K8vbEB+J0Sw5Fg=;
        b=CT52dBKnC/kOkEWD+iWbKSIhjG2+tPIVL6FeynzPOkt0Mqv3YDHOfzwGi4KC17TCHW
         yFvpk1U+awLf4go/cBkcPM4CiymzLidZ1pNESZ/dgRbGlDKn1McYCut+R7Cfr2o8Pg/a
         WLZWiSf3lDxeTgT3MOTmDR5UGTrnqtpvp3LC5xI7cDPW3qqP6hY19KV19KDSHLopT0YS
         fin+ki9IgatOJuYQY8pFXf3rG0f0jUlnsABMbd8SgWa7uO6msYPqjQmKfK9ji2wYykd4
         zfM7lhWQdp0bID6Ge5OQZK6I+cGMIwEK4nyx7GrjQnb1OU9sSxpFTO2e/mE4azRVvMHz
         cIBw==
X-Gm-Message-State: AB4q+uGOHxEZGqN3x6u9LOmxnZG6wUiIYp2StY8uIVX12+8A4YvcVtYO
	HRBWAGx7ZxtyCp+axtMWOZdOrckdgOCDnlXrdJiEa2ZAVZMiJWewijL0vek/VBibIxEheZEOgQo
	UNBrYRcI0jMnDnL14LTCIFLVp+0uu73hgX4+qo/Gevytzr2GM3zNj+xaqucj6FdOaFHHVbSlCQO
	c=
X-Gm-Gg: AZFdTZffwkY0pJvHdsHnJxyUb/clISU61x2wkFAxVukXJR1xKowwtzL5ORIQitm3rwL
	mZ/BgKR8V3QfrfUtP86wJfzyn9bJz1JNFK6rrv/1RNi84q6IAFljQDVoJsEYS0RK4tb26Vx9K2q
	AsXXrF6EQjCnpwl/2r4RcOrqIVPBUN5GyM6wJSLgM8fLtN8SZ/NkdZloMmwbiC9Cw+xW1pArvIj
	i6MbNAazRPVyjt8S8p7bxjWi3AzjNtftO7aaP5SuYHEssEZuya9kMjRU0wey1cLodhNEbTw01Sw
	ieULzNlT+Ug3W3DiqFpJO7YgKF1qkz3DRX6exQ6ZvGrP76i5+pXY1l/itjlVyaKtkI1a3yP14pM
	b8JnxjzCrPeF14C3u48w8EymKqVxy2/svHU6bqTbrSGmzPC5OOxtWebvKKLXynhkV1TW2ea14YB
	rrIetOyBSovAR1fxZe
X-Received: by 2002:a05:6a20:94cb:b0:3de:5abb:ac8e with SMTP id adf61e73a8af0-429ea785c84mr4419818637.69.1797568006590;
        Thu, 17 Dec 2026 20:26:46 -0800 (PST)
X-Received: by 2002:a05:6a20:94cb:b0:3de:5abb:ac8e with SMTP id adf61e73a8af0-429ea785c84mr4419788637.69.1797568006055;
        Thu, 17 Dec 2026 20:26:46 -0800 (PST)
Received: from alfred-sh01-lnx.ap.qualcomm.com ([114.94.8.21])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3dae6489csm7249657a12.10.2026.12.17.20.26.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 20:26:45 -0800 (PST)
From: Hongmei Xu <hongmei.xu@oss.qualcomm.com>
Subject: [PATCH v9 0/3] nvmem: add Qualcomm EUI-48 MAC address nvmem layout
 driver
Date: Fri, 18 Dec 2026 12:26:38 +0800
Message-Id: <20261218-nvmem-byte-mask-for-split-macaddr-v9-0-9529640df916@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAP61JGsC/43RTU7DMBAF4KtUXuPK43+z4h6IxdixqYE0JU4jq
 qp3xylCZEEkb0Z6kvW90fhKShxzLORxdyVjnHPJw7EG97Aj4YDH10hzVzPhjGsAYPQ497Gn/jJ
 F2mN5p2kYaTl95KnGgF03UpTaWQRumTKkOqcxpvx173h++cnl7N9imBZ4eXHIZRrGy32JGZZ3v
 32ioW8GyigImwyoBDbA01DK/vOMH2Ho+30dZKmd+RrWLTCvsNNJIgvMci03YLGGTQssKhwYB2O
 0sknrDVj+wXW0wLLCTLgEnmGKATdgtYZlC6zuNw7A0TlhRdqA9RpuOoWuMHLlrAeJ3vsN2Kzgt
 s8zFZZdQvAygurEBmzXcNPGtsIpKicR0Wn1H3y73b4BFao/6VoDAAA=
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797568002; l=8755;
 i=hongmei.xu@oss.qualcomm.com; s=20260917; h=from:subject:message-id;
 bh=Z7Cr5ZruNflqDjFEa551W1n5XsdZ2KkNp/hCGS4Ma9k=;
 b=NDwL8m41qwfDCBo7d5l2zOzhhyET60DFhhSOkIptbsIxkAMNck/Xpn3+UzeAJioWkCwzeYBzf
 zENgw1RUobTDPMLCgROOyYKt4M+T5JLFtt2JhNYxQBtLBFXSCNWKyr2
X-Developer-Key: i=hongmei.xu@oss.qualcomm.com; a=ed25519;
 pk=8J3IzbyuOOHSwLvktng8AEQIdStEQDAGNCSOlkASmk4=
X-Proofpoint-ORIG-GUID: OHI_PYyVmAcXN5fSXCVIFEdRDIaTKiia
X-Proofpoint-GUID: OHI_PYyVmAcXN5fSXCVIFEdRDIaTKiia
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDAxNyBTYWx0ZWRfXzvhQyr3g78+N
 MmQQjl3NEPHJFT0sqgGDqZ2KXYgkGZqPJeKIwcAI/Ur3t0aCvI34AZZV8ibyevBt2LWVaeKAigy
 RHKj9BSkB7yrHo5/wqtUfHGEzvtgEUd35jrzP8yfKL1KxRV8Pfpa3TP1U0owUykZEYYsFdJdwiO
 ZP9JaS3f7UJdmb/PBj0cUJZHju1OIdqBMsvbf6i3KQ9UNzbBgHlD+mjy6OuRhiVhtHZ5cqRHUWz
 JqkJxThLvE0KzmouE0biTKeMQBg9UwxhubJ6eQiEnHcvqfd248GltN9mKQP1L4SBDWojmmQ0IJr
 TBvrAOprE2plQJIyrxZBnhticVgwjC+oe17sobrE8HifQc1F3wU31FBFrOOvY/ULf3BLBu9Mn1A
 dcPUNAkWM9ihDOmUBVNvfpokusQI8SkdF/4TAPlREzW9S0Nv+mMi3JusBzSUmcdSO3jv03Igcbb
 zsZCZ37xfFhNX4/kpiw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDAxNyBTYWx0ZWRfXwv0cENErPqbR
 Ca7FhUBMpUbWe5Xq8gcj637kB3CsJzEJdbY3z5HICx1VTS2295OLy6uz9A8XtG2CVXBncbLJ/qq
 5tU0UHR7nHCdRCVMkFetv/XCRRlZfjE=
X-Authority-Analysis: v=2.4 cv=HpzjiETS c=1 sm=1 tr=0 ts=6b24b607 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Uz3yg00KUFJ2y2WijEJ4bw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=K7yOKCNNGHg3bJIKYyQA:9
 a=zXs0vQ2lPdnnXklf:21 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=3WC7DwWrALyhR5TkjVHa:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 impostorscore=0 adultscore=0 phishscore=0
 lowpriorityscore=0 suspectscore=0 spamscore=0 malwarescore=0 clxscore=1015
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180017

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
Changes in v9:
- dt-bindings: remove second example which used a bare (non-SoC-specific)
  compatible and demonstrated the deprecated direct-child-cell pattern
- dt-bindings: remove description sentence recommending deprecated
  direct-child-cell usage alongside the nvmem-layout node
- dt-bindings: switch to additionalProperties: false with explicit property
  list; drop now-redundant not/required block for bits/qcom,byte-mask
- dt-bindings: drop label property; cell node name (the part before '@')
  is used directly as the NVMEM cell identifier by consumers, and must
  be unique among siblings
- driver: remove file-level comment recommending deprecated
  direct-child-cell usage
- driver: use child->name instead of kbasename(of_node_full_name()) so
  the exposed cell name is the bare node name without the unit-address
- driver: remove label property read logic
- Link to v8: https://patch.msgid.link/20261217-nvmem-byte-mask-for-split-macaddr-v8-0-fe594aaa9653@oss.qualcomm.com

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
 .../bindings/nvmem/layouts/qcom,eui-48-addr.yaml   | 101 +++++++++
 .../devicetree/bindings/nvmem/qcom,qfprom.yaml     |   1 +
 MAINTAINERS                                        |   6 +
 drivers/nvmem/layouts/Kconfig                      |  11 +
 drivers/nvmem/layouts/Makefile                     |   1 +
 drivers/nvmem/layouts/qcom-eui48-addr.c            | 225 +++++++++++++++++++++
 7 files changed, 346 insertions(+)
---
base-commit: d26955e57475434b59d43ba372b2a50d33d5e0ed
change-id: 20261110-nvmem-byte-mask-for-split-macaddr-a4698a128057

Best regards,
--  
Hongmei Xu <hongmei.xu@oss.qualcomm.com>

