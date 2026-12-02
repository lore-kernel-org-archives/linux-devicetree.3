Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796205603;
	b=BsAsHG4aZAuNh+Zj7ygoEO4s/JAlrZ4yr1cRkGggDWmZVwoYNeZYnuvrXoo+fnCx2hdU
	 nPtdWr6rwBQOHvUu+6accPjk/ZzV2TQzZY9IULqJEpjd3TMCF750b4UxpdL8ObkwvZzvD
	 rf5UwvDxoP4yKEOjLE7E1VRRh+6YLGkUYlMSmSBoJYZHKA+cuPB2XUoaHg3HPMJX6L6Wb
	 yqJE2sachw2IEy8tVvEm9lwnNmQ6S1c3r+tcf3yui4ajlpBwK6YE8Fp5LDjzPLuUUGu2Z
	 IogL1ZA06T8q8WT1LQ0WRSUHB/KEBoIxcLbv5rmCdpcAlV3IiaFaoVx39EyWtGMr02Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796205603;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xqbltZpLe7JYrvYEpOzlSqThlLKXwtzYake1awCJSD8=;
	b=pM0Pu1O6ScYAk7qx8L4LN0QY/v1VaNwYGvYDeEu2IwXBYFVwLC1enmNO7MZ+n+kUA/cJ
	 xKFax+oiTavAB1TcdBkmab69LFjTs4iH3J/PyRnAFxG2UHCf+3X17P1RfcrilHs5IK/C8
	 8mHAs3Gzmz+x/MU7EnU2HWxVOYbyc08yZY5hap7TFUSLxYUp1YQARIQJZdkZthgfxNxhC
	 Tdt1XCMmzcoYKUK2T0lyZ8eZmwntjJyslbMYT8pvQs4a+mHdjGiEE3YDMnLPrRqTVzxHs
	 XzQJVaz/CSB8NSAY2KSEF6SBDAhNUDoeAhTAy/Ha1Ox+Y4RitybQgnapQjCE3YsiaxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kCVbQ8cY;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dMk5PsME;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8920606A32D
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 10:00:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8920606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kCVbQ8cY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=dMk5PsME
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B26p6sV2382915
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 10:00:02 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=xqbltZpLe7JYrvYEpOzlSq
	ThlLKXwtzYake1awCJSD8=; b=kCVbQ8cYxSGY4e/FRBPRsiss8pp3Bchp5l1cvV
	PH8c0v2e953qJN4RNS97oAYoVc+6BmApORfAcX/s9I5qazYLBZDVf0LXo9xOKnKy
	krAMtB3zcz75ARcUnVvulTuXNF6rYfUyfRW/MMtXhF72gvY5TRAh7pbKGgF6lxuI
	IzEXX7xrfrn/hU3kWUHrObhN8M+EgxdykhZyHLwOlx5tfqC+hb8TG8KCgzlwug6G
	t86feQxvVHZ4ylQWS4PEd1/TQqCwn+sNUQyPhFjDjEPFEEDq8hQ5qxUmsDG7MFhB
	ogHH8k9D+HaipJOuONh/Sk20lGBX4xaOHXbzDYSF/s8k2ggQ==
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com [209.85.219.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja5p9jqs8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 10:00:01 +0000 (GMT)
Received: by mail-qv1-f70.google.com with SMTP id 6a1803df08f44-9210a12765eso230365356d6.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 02:00:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796205601; x=1796810401; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=xqbltZpLe7JYrvYEpOzlSqThlLKXwtzYake1awCJSD8=;
        b=dMk5PsME4+ASDOy6YgWQD4iCU57DxrXp/51Z0rpu/DC+7huJUtO4bGnFE3phJF5wr7
         rNqfMkmgOspsgLlWmPbkSkr6Eckl1nIBM56NEFXvgY9sYlElfVjv0yyqsAfOwLzvlwR7
         4YSwpLVwoYP/BDzt8u+Rc9kUj7w8qLTJvLw1BiClWMO6dv9s6nGrsQYDYso9wdiVUQCJ
         t/fkHX5Pu3zWXftJM79jXu7WvZuc6dMeMmm4uBFnF0udPgVsWLO/rdmxMxnUgURqqFoq
         0IfQQ2cG59LeBTrmW7+hCqHRknHTZhpigw4akkI7/CXYbmt2GLGc8keTLKbkvviats8F
         RI/A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796205601; x=1796810401;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xqbltZpLe7JYrvYEpOzlSqThlLKXwtzYake1awCJSD8=;
        b=xUozscEh/0cQ6NUm/PrbgiwOOy/SYDk8rtP0epvyWYvd1WNmS6MtNk26+ZEKhYHWCu
         RJQYP3XNSHLbgmvr0Jb9CkvqXGn/E+MjPw0g0DW7YNIyclHmzmVKaHit6qG8D+CZX91w
         WaGJzgbV1lmRdT0jpT5ep1cf7Ru5KGVWwqGafZejdrcJ9LSd9qiVyL9PTeBaiacbD794
         OPW4nyctVUGQ3Jt1sD7JlbdqpEkk3ROycQwIPsSJX/wJNY2I2vMPAXSdZb+D1Ggvwai0
         3rlwzByg1zQvSSqXwVQYmrlH/qVrxg3BqxKARgSif/uLqP5jzQATpqNxL1n2Ls1moS5R
         mkpw==
X-Forwarded-Encrypted: i=1; AL+hErHVa1CjWU6xZ7AYOgV4BTcp+QtS9ovsKqMqzfvZOLgs2Td1RBFb6H/mKd4rdIyDM5zG6uUaP2L4AtHP@vger.kernel.org
X-Gm-Message-State: APuU4Z8T9RzKvvlz0/rXvGjpwRMi7dLF6qj9ZN6oKag76m4yE/PjJLRt
	1X5sHpTiqmSSsjzoErJSh5dWLYsjHacW1S15ommeiTcObiAj7Fa7x+XNiKvJA1MSgma28Q4PKH2
	GE2siAAnGRVWI0pAxUSQ+CO7wthmWRFjXYjZm1SI6sA4zYzuqHNQxE6kYp9OgmDIp
X-Gm-Gg: AZFdTZevhaez4txC0anTndP0SaChxQDU42IspALysSEkfCwCADFX0oZ3Ka5vpfhrqw+
	K1PgnfGWVokSd58IDdMGs4gOCVUbvo5yWl7tmJmiWD8UdQm7l6CUqB3tWePHkKgsaeULjU8sC7a
	TTie7h8aZCbnDannYoj0wiEIj1Y0bYBsll76XpmwIEtQY78vsrQ5KtBDLPhMGQoEvOX8OGq0dqu
	RajqyBDcMCkpi18etcW0pOtUhHB3qJ2H+VMIqvnVxGyJnpwBGD5Po951CjWIiIImKVSmFss2uH2
	YYMUi4clcbg0qvRJjfcWvYOXEDOkFBF1LoZD7LFmCN0ijZX48vainsb94Y1tWetNKf7CIqBAcMQ
	JhANVweVPbOtH4wJAS59Z+pbt3q12dCvShDwCy/M4976ot7SoSqVWWJMLUnxzadUVzz/5zMdE6M
	REoNehzhEuQPg5fggNoiqD5FLCjeYLaFpXAlx/YKA0CA==
X-Received: by 2002:a05:6214:21cd:b0:91f:289:5ea7 with SMTP id 6a1803df08f44-921349daf4bmr771625146d6.5.1796205600629;
        Wed, 02 Dec 2026 02:00:00 -0800 (PST)
X-Received: by 2002:a05:6214:21cd:b0:91f:289:5ea7 with SMTP id 6a1803df08f44-921349daf4bmr771624936d6.5.1796205600133;
        Wed, 02 Dec 2026 02:00:00 -0800 (PST)
Received: from WENMLIU-LAB01.ap.qualcomm.com (Global_NAT1_IAD_FW.qualcomm.com. [129.46.232.65])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92134a0f5d7sm347274266d6.37.2026.12.02.01.59.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 01:59:59 -0800 (PST)
From: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
Subject: [PATCH v8 00/23] Add CAMSS support for SM8750 and Eliza
Date: Wed, 02 Dec 2026 17:59:32 +0800
Message-Id: <20261202-add-support-for-camss-on-sm8750-v8-0-a07210023c55@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAATsD2sC/4WOyw6DIBREf8Ww7jWAgqSr/kfjgvCoJFWUq6aN8
 d+LdtFlN5OcWcyZjaBLwSG5FhtJbg0Y4pBBXQpiOj08HASbmXDKBWNcgrYWcBnHmGbwMYHRPSL
 EAbBXjaAgqDS1dZW0SpG8Mibnw+s03NsvJzctWTT/yi7gHNP7fLE2R3sIJWOs/itcG6CgvOeaM
 VUJL28RsZwW/TSx78scpN33/QNSQbJY6gAAAA==
X-Change-ID: 20251126-add-support-for-camss-on-sm8750-506c4de36d88
To: Bryan O'Donoghue <bod@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Vladimir Zapolskiy <vladimir.zapolskiy@linaro.org>,
        Loic Poulain <loic.poulain@oss.qualcomm.com>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Hangxiang Ma <hangxiang.ma@oss.qualcomm.com>,
        Bryan O'Donoghue <bryan.odonoghue@linaro.org>,
        Robert Foss <rfoss@kernel.org>, Andi Shyti <andi.shyti@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Frank Li <Frank.Li@nxp.com>
Cc: linux-phy@lists.infradead.org, linux-media@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-i2c@vger.kernel.org,
        Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Atiya Kailany <atiya.kailany@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796205591; l=5886;
 i=wenmeng.liu@oss.qualcomm.com; s=20250925; h=from:subject:message-id;
 bh=fIDj6ehHO/7E9TH0kfk6BodpsKLKIS8vgk/qmD2ahe4=;
 b=EOEtxqXOlNtgh+8XOc85gUI5EsWJglwZ58DcQt5gGXC5LAWPOCwJAiUD13lVz6G/VJUjDfcan
 TmhDB1LJBGGBFmypM4clU7uC4GQtxWfktvQhGJ2lHFpTfoleD2xvwPX
X-Developer-Key: i=wenmeng.liu@oss.qualcomm.com; a=ed25519;
 pk=fQJjf9C3jGDjE1zj2kO3NQLTbQEaZObVcXAzx5WLPX0=
X-Authority-Analysis: v=2.4 cv=Ft6QbGrq c=1 sm=1 tr=0 ts=6b0fec21 cx=c_pps
 a=oc9J++0uMp73DTRD5QyR2A==:117 a=C3Dk8TwHQYyIj7nOf9RCJw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=9sjLsKIueb3xIhnBvT8A:9 a=QEXdDO2ut3YA:10
 a=iYH6xdkBrDN1Jqds4HTS:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfXxIx4R0co70yV
 5qBpd1sthepgJZlRYqY/R9Ev5hEQwjhw0pfUDKOWXnJtFB7BDFRet0wNNgKU6q3RH0GxqozS8v0
 ++zYig3fXfDlg/6xVLFO2vG1ayDIlnQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDAzOSBTYWx0ZWRfX1I2HdzYdIS6F
 IbfDrWEDgd6w/vMY6N22oBL11ayVGRERX794XphVw7op7Gr7PqNKq9LOxhF54DmCS6ve8sYqYmU
 xUB3d1Jru2f0Us10DOv71devPnTAIAPCECgT7qXAqd7TdyyEBjQZraaONRMedHJLH4UpsxjGLz4
 MQv2feYFm2W2vI77yMJQNjvZ9fq0FCFaMhskaCCxjVTjGLld1Q7wZxHl7ibE24dIZG6KWSJC3nL
 8WdXH58CagudGP5d9VIkyPYUQzf+jbqR8FdJZaJU1ZsmPlkJfI5IkpYtrCSfLHUoqNr+zgykyUH
 3iKnAvCtF6IxQZTrMVPUfaDGQetW2aNS5hmY99PzvREHOIjv1wmjZpiZi36elkzOQW2lMXSAD/X
 fwJjtuve5ZrA+FpuTROD75CYp3wXSSB31KZlsfc3HtzBeIs6uH9q0zdIzgk013fC/bXhuwdSTGm
 jVaD88NmE+9AVHSSoLQ==
X-Proofpoint-ORIG-GUID: Vs07qWpGvoaLkFB6h0JflEcyaWZIGvFQ
X-Proofpoint-GUID: Vs07qWpGvoaLkFB6h0JflEcyaWZIGvFQ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 suspectscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 clxscore=1015
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612020039

This series adds CAMSS support for the Qualcomm SM8750 and Eliza SoCs.

SM8750 has CSID 980 and VFE 980. Eliza has CSID 970 and VFE 970, which
are register compatible with 980 apart from the VFE RDI write master
client IDs, so Eliza reuses the SM8750 CSID and VFE support. Both SoCs
have TPG v2.3.0. The CSIPHYs are described as standalone
phy-qcom-mipi-csi2 devices, linked to CAMSS through the OF graph.

SM8750 has 6 CSIPHYs, 3 CSID + 2 CSID Lite, 3 VFE + 2 VFE Lite and 3 TPGs.
Eliza has 4 CSIPHYs, 3 CSID + 1 CSID Lite, 3 VFE + 1 VFE Lite and 2 TPGs.

Changes in v8:
- Rebase on next-20261201.
- dt-bindings: phy: Make qcom,sm8750-csi2-phy fall back to
  qcom,kaanapali-csi2-phy (same CSI2 PHY IP) and drop the
  "phy: qcom-mipi-csi2: Add SM8750 support" patch.
- dt-bindings: media: Use data-lanes = <1 2 3 4> in the examples and
  align the descriptions with qcom,kaanapali-camss.
- csid: 980: Issue a single reg update after the AUP address updates. -Bryan
- csid: 980: Drop the unused lane_cnt in RDI configuration.
- tpg: Drop the TPG gen1 version gate change, v2.3.0 is already covered
  by the existing 2.2.0 check; retitle to "Add TPG support for SM8750".
- Eliza: Add Eliza specific CSID/VFE clock rates following the Eliza
  camcc frequency plan.
- Eliza: Select the RDI write master base by VFE version (970/980).
- dts: sm8750: Use the kaanapali CSIPHY fallback compatible.
- dts: Drop clock-lanes from the CSIPHY endpoints.
- dts: eliza: Add MCLK4 pinctrl.
- dts: New patch: sm8750-mtp: Enable S5KJN1 camera sensor.
- Reword several commit messages.
- Link to v7: https://lore.kernel.org/r/20261114-add-support-for-camss-on-sm8750-v7-0-8ff2a11835f6@oss.qualcomm.com

Changes in v7:
- Rework the bindings: describe the SM8750 CSI2 PHY with its own
  "qcom,sm8750-csi2-phy" compatible (plus the matching phy-qcom-mipi-csi2
  entry) and move the CSIPHYs out of CAMSS as sibling PHY devices linked
  through the OF graph. Drop the Reviewed-by tags of the CAMSS binding
  - Krzysztof
- Add the "top" register region to the CAMSS binding, a PM clock list for
  SM8750, and include the CSID clock scaling patch - Loic
- Clean up the CAMSS binding (reg-names, clock names, unused clocks and
  interconnects, iommus description) and reuse the SA8775P TPG resources
  - Vladimir, bod
- Rework CSID 980 and move VFE 980 into its own camss-vfe-980.c with
  dedicated SM8750 resources, dropping its Reviewed-by - bod
- Drop the two-phase CSIPHY patch, the CSIPHYs are now handled by the
  standalone PHY driver
- Add the SM8750 DTS and Eliza support (bindings, driver and DTS)
- Link to v6: https://lore.kernel.org/r/20260721-add-support-for-camss-on-sm8750-v6-0-a5f841061d18@oss.qualcomm.com

Signed-off-by: Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>
---
Hangxiang Ma (10):
      dt-bindings: phy: qcom,x1e80100-csi2-phy: Add SM8750 CSI2 PHY
      dt-bindings: media: qcom,sm8750-camss: Add SM8750 CAMSS
      media: qcom: camss: Add SM8750 compatible
      media: qcom: camss: Add PM clock definitions for SM8750
      media: qcom: camss: csid: Add support for CSID 980
      media: qcom: camss: vfe: Add support for VFE 980
      media: qcom: camss: Add TPG support for SM8750
      arm64: dts: qcom: sm8750: Add CAMSS and CSIPHY block definitions
      arm64: dts: qcom: sm8750: Add CCI definitions
      arm64: dts: qcom: sm8750: Add camera MCLK pinctrl

Loic Poulain (1):
      media: qcom: camss: csid: Scale the clocks with the CSI-2 link rate

Wenmeng Liu (12):
      dt-bindings: phy: qcom,x1e80100-csi2-phy: Add Eliza CSI2 PHY
      dt-bindings: media: qcom,eliza-camss: Add Eliza CAMSS
      dt-bindings: i2c: qcom-cci: Document Eliza compatible
      media: qcom: camss: Add Eliza compatible
      arm64: dts: qcom: sm8750-qrd: Enable S5KJN1 camera sensor
      arm64: dts: qcom: sm8750-mtp: Enable S5KJN1 camera sensor
      arm64: dts: qcom: eliza: Add CAMSS and CSIPHY block definitions
      arm64: dts: qcom: eliza: Add CCI definitions
      arm64: dts: qcom: eliza: Add camera MCLK pinctrl
      arm64: dts: qcom: eliza-mtp: Add PM8010 PMICs
      arm64: dts: qcom: eliza-mtp: Enable rear camera
      arm64: dts: qcom: eliza-evk-imx577-camera: Add DT overlay

 .../devicetree/bindings/i2c/qcom,i2c-cci.yaml      |   2 +
 .../bindings/media/qcom,eliza-camss.yaml           | 283 ++++++++
 .../bindings/media/qcom,sm8750-camss.yaml          | 298 ++++++++
 .../bindings/phy/qcom,x1e80100-csi2-phy.yaml       |   9 +-
 arch/arm64/boot/dts/qcom/Makefile                  |   4 +
 .../boot/dts/qcom/eliza-evk-imx577-camera.dtso     |  84 +++
 arch/arm64/boot/dts/qcom/eliza-mtp.dts             | 187 +++++
 arch/arm64/boot/dts/qcom/eliza.dtsi                | 533 +++++++++++++++
 arch/arm64/boot/dts/qcom/pm8010-eliza.dtsi         |  81 +++
 arch/arm64/boot/dts/qcom/sm8750-mtp.dts            |  71 ++
 arch/arm64/boot/dts/qcom/sm8750-qrd.dts            |  71 ++
 arch/arm64/boot/dts/qcom/sm8750.dtsi               | 755 +++++++++++++++++++++
 drivers/media/platform/qcom/camss/Makefile         |   2 +
 drivers/media/platform/qcom/camss/camss-csid-980.c | 473 +++++++++++++
 drivers/media/platform/qcom/camss/camss-csid.c     | 212 ++++--
 drivers/media/platform/qcom/camss/camss-csid.h     |   1 +
 drivers/media/platform/qcom/camss/camss-vfe-980.c  | 219 ++++++
 drivers/media/platform/qcom/camss/camss-vfe.c      |   2 +
 drivers/media/platform/qcom/camss/camss-vfe.h      |   1 +
 drivers/media/platform/qcom/camss/camss.c          | 385 +++++++++++
 drivers/media/platform/qcom/camss/camss.h          |   2 +
 21 files changed, 3631 insertions(+), 44 deletions(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20251126-add-support-for-camss-on-sm8750-506c4de36d88

Best regards,
-- 
Wenmeng Liu <wenmeng.liu@oss.qualcomm.com>

