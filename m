Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429211;
	b=kK08VfCPIwjV6U9oc6VhLVXBTFEc/OBtg1Kkr7Yc8LyklnivZqfIQvQLzZROrQHffeKV
	 XsSypiHGIYuYFatoT5vlyKhYqkvp+nL8JUwF/xuqT7iS4sGvH4XflxW5xhWoLRIVASwy8
	 VtHIXmYifKcLV2PMkCF296jSrYsp1VElTBpD8HgCw6+65MuWdlkXbHt1/FVriXZKhAVWC
	 7LuhOj2u8iPJ9KnRJZedfNJaVrgeE6sA7woZz7aCEo5ywsRHiE2QTLtNmZ/vgYR2P/hf/
	 3JWPiJPArnh10QVmhjA7s/GUf9dunWBtoUNTG/ME+hR9DGDKh3GikK6s27Ftne0cIWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429211;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HGO7T7C3RFX9umr3hyEirSSr0LtcG/J6dyMEDbhpqsM=;
	b=uTbhbSQw9nVvKJUh6TGH/CDRTW6MoYvmpAgaqzNlChOxPfmCpe7WdMqH+E25KAeT3Wv6
	 Hqx9MJIZ7xqn3f128jtDqNxaoEeiamXzoIFzPzauXl2zKu9Ln9wSf3T6noa//gTq6gjtq
	 WaQ3eWZ8JfZ8nct3cHQgSHdbzpn1YGQiXZNTp0ycFhOtjFbeV/iGYmUHlrhqWnVzx+bHr
	 51Ufix01d3W0W4Z8J4/YvDV6EKAGqucMzRsqhAMZO3+54ypQFHXNNjEP+PEGGuHQ6Bn82
	 QUfGQewb2YIgLDiukjDembl1tk5GNRYHp0yHBVuldA7/N37E6lq9SqW5VNxbbqe63zA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DehvcWvD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EIY8z6ae;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8251F606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:53:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8251F606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DehvcWvD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EIY8z6ae
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbMIt2030865
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:53:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HGO7T7C3RFX9umr3hyEirSSr0LtcG/J6dyMEDbhpqsM=; b=DehvcWvDfeaVqdzl
	quONmbS7kVuCQh9zsYvWbvfvDhlDYrN4M8Ok1xXf3lez1dYQpgVuN+ErdH681Zb5
	xBldieTrsALeyh71yFl8VC6od8X4JbuXaoz6jvNZoLFujPLTYMgRYqIYb4cKwsXH
	YFY0IfrwgymYUVqZeouWlwB3LX6RLiz6YYRQQSSmPqaw/JXt6U/LmaMY91Dqkko1
	Nmm9nCOKB2dDabyffiHtWKa+27cQIrMcN+PqUipy6qw9Gw0KC+d+0+UYVc3piVNQ
	cmreISBAuIkwbsfP1LgoxwZmhOl4jSu1hzefFla523+wKscFovBnaS0cwNSWL2rq
	myMr3g==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com [209.85.160.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhhjjrbn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 13:53:30 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id d75a77b69052e-55effa881b1so28076011cf.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 05:53:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797429210; x=1798034010; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HGO7T7C3RFX9umr3hyEirSSr0LtcG/J6dyMEDbhpqsM=;
        b=EIY8z6aeSU3/XaeXE5pLIOWHhasmgDh88DlBT3AU5n/dE+f/5+hIWV27LUFtuu6ni+
         uZajSgJyXm2d66VnXxEXGEojrRrlIBkEllCMvtmDZShFirhvWOGH0ZR4V0Iq5Hmke2/5
         BL6qv6ckle8hACbha2bjK0i3GN5tTVwCKPKQZBQprnDLbR9P2YQLce0iyjSnDyeOOCow
         Fq6sD1rjSdvHJRh1KBdBKf5svUKN4innd2sKjjGjXWgqmXbzgCVggm3gPnMLMqGTxMQ7
         7azeZ0Nfc0qBRw1SnoxBJItMkPGFPZymodv/Ddado3RWXUMdQin0Nr+lu8LEoZF2XM1r
         GHzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429210; x=1798034010;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HGO7T7C3RFX9umr3hyEirSSr0LtcG/J6dyMEDbhpqsM=;
        b=rWr4R/vxqb+3pnglNTvaK7oB1toYK7+Ec/SkCxp/dDzGxfFLKedINweOvD8PXqizc3
         fiYwdxGaAVQLVocXde/9hFQP1AQSbp/ahzSzSr1f6d95lgnxUlY7VeCEXk+DdgRwfRhA
         MLgS4InavwAwLpVt4S91zFj03F83C0QjaUapK5DaLTCgDdcSAVVvksd1aUcTgwzyDV6R
         97Mx58mrkddtUPWFsm17MtoDv4+5s6v0jTPjh/dEy0NyFRV9LMgI1t58qihnCR017Hc4
         yzGL0moz0todpMzHh/YBZmRaj5GrSeZALY3mRRTElXF7Qf54hEtmMJGqSOxzbxFDPMee
         3l6A==
X-Forwarded-Encrypted: i=1; AL+hErE/oEV81xqR9tZFyqQskie4HrKCJS5GpnbFDj1q3+694oufV14oQ8llCDAFFTpxLHizd4qJS8OJ6EwA@vger.kernel.org
X-Gm-Message-State: AB4q+uGzPTjoyTT7zZGXdV6TJxWSQiFlzNh1oQT/vJt2TqOUD9oT2GjH
	fNLL0lHP2UTIRWYpM363pDfeO8NhbZJpeNi3Drf/pDyDvDGobAFUqqCNTi1o5Ky/2Gju8ZqmxnK
	qfdvUU4OxvY/4t3GTbkXIatkT+Rf4TzurmUgXlejZztrleWoA+T80V0a/lLfA6Fw/
X-Gm-Gg: AZFdTZetBYfCLxLJ7vYVpr7jZJSNkJdKgwU5lMHttYE2UoK/OEDIgfo3+cVtp8N+Qse
	jaboc838UpWAGj4qzpcE2G6+Hhz2BQdpiywzxLE2h6i6k5jZZxQ1hI8MljG/sgGomjRNgD2BJTx
	CP/Ri/06WIh/truqdEBmejoMts11y5+PEhS24BetLPB5EUlAwI399jqFuVFUyONcIUh8lwrqe5/
	GNCv3kXPA7GshPSECyB70FXZY9FabkJWKVyTDDZcGjzALutqZFJ6dywL5OGk09zhoX4/7L+FIHQ
	mPLZ9gX8voFrCuXNrdG5ud/79NMPAgSbHBqUJs8wh0VDr7HLjBeCps9KC6HEtgUhRFguys2dBAB
	tZfcXNQEQ+uSPPLw9zsHZhaVY1JPEgQcA6twUvTMickMZc6lugLF/lMwXNRtPeleN8FSRJG9ATh
	CvyFK60QDb18JBe/i4u/Ef3igeUaJBQGlhsBufkWqHHM0vIHdam5NSrHllH5gFJDW/sn+58pxNk
	A==
X-Received: by 2002:a05:622a:1a86:b0:560:2105:5006 with SMTP id d75a77b69052e-5603dceb5ddmr52163651cf.26.1797429209669;
        Wed, 16 Dec 2026 05:53:29 -0800 (PST)
X-Received: by 2002:a05:622a:1a86:b0:560:2105:5006 with SMTP id d75a77b69052e-5603dceb5ddmr52163111cf.26.1797429209096;
        Wed, 16 Dec 2026 05:53:29 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8bfc1d61sm110166285e9.7.2026.12.16.05.53.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 05:53:28 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 14:53:10 +0100
Subject: [PATCH v4 2/7] dt-bindings: arm: qcom: document Seca Ride boards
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
Message-Id: <20261216-seca-base-dts-v4-2-2a286681f848@oss.qualcomm.com>
References: <20261216-seca-base-dts-v4-0-2a286681f848@oss.qualcomm.com>
In-Reply-To: <20261216-seca-base-dts-v4-0-2a286681f848@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Yadu M G <yadu.mg@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1506;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=CugslmeZUmGCsvcEjUde/RSzGYVfi4AOsHKjgLl4GnQ=;
 b=owEBbAKT/ZANAwAKAQWdLsv/NoTDAcsmYgBrIpfSds/DnUe55SmMnKP149PaL1/65jXtWaIoL
 yCytX4Z10SJAjIEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayKX0gAKCRAFnS7L/zaE
 w3h2D/deZKM38WGE0GU0+LX056AZdX5c3/7Ozs4UVmahw0We4RTgfgHCtBfKfrcaYaXcMKIn/w9
 OO3x5DwnS6aodp/SIgO0yvDPa85vWb0qZ+LDRAoGLY4ti/VFGSmYppq8ci9xPceafBwiGFFL2X3
 9Onxrvqz7gdjcKAdhzIOLgnPFWSOVM6ODQFlC4oRyybdry6Sl7tnyiv6iOJDAgb95z+AUYXQH8p
 F/gOYrvEG5P3iEBoL5WlBk9wCj20VaKS6SeSrbYe3KfON19HRPfhBFBFPdxr8w1k8LWmwBwm86w
 NWsObEZmSf/yz9LN5zdqmzPNdocoXw31SlLXmGVaHTz/9fI28KF3xKMvVpWjWOBlC5ZrJaqqgFi
 pl4WeG7v9GJypPYvsAmclT6vMef1uNkNR5ZeT0RRS9OVix76N2GxAI7Hknv1wajKJNyx5cZRWPe
 XiHgneSpQHPhfJcs5mM42nMg7kI0zq15CHysEjaJqeR1KrF0eYLlrskX66IhE/UXxfRZm5zfisD
 EjqRpwEDrl/GZjIacEMKV4H4Aoobb1wQrSxXtnUZ3KSXaLN6EoKI9yj5m0MCiBwHAiER1wgllAJ
 D9d6+z6EFormCRyf29AFcPHENp3J6266y7pKn48a6omGzAq7L/nLq3UwT+Truc17HMV3Mkzvtnc
 EXvnlN/UzYc4L
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: P7k4YR9cuvPKWrEJWcUpMfx8Xd7pwDP3
X-Proofpoint-ORIG-GUID: P7k4YR9cuvPKWrEJWcUpMfx8Xd7pwDP3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX3aIxESdZX7zZ
 431/pvinhySfSCUYUtvUHdRw0cKcCks6NTJHq624SpZVW+lgS5maOucDhSixrTrqsTO6kD0qBhK
 /qeW9Ys8t/jujC/cwDbxWewjCewlaIQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX68VaWesgNETi
 wYFereRRi7CSwj8Z5mafRexKNLJYup6jjK4xIpwnEohRcB+CfQlvswdTuBA0U7hjhow+3Mao3zf
 c3Y74QuMSNfcd4/sjYKJHEDGmjjNgcwha/e94VadyXyA86pcl1uQkvVNr0MO3Qqve+APuOv1oa8
 IX9fgn+FGrKngV/H329wUgMJAYorjyIXj+OgzR2JMKtMQfCXmjZsopx6NVs0Sl+JtqVpR+NP9JF
 zuk2LfBSsc9wst8pn8v6uFY6Z3qDIFjxx61j/v8K7uUX1l1l0gLhRTQC8pjtiULuWIztW9xEqSA
 US3e+LUCEGCh0OTACEoKjjXhM0l9Jhx2KQ6jxMXTkr74zxZegYXR6LkIteRcWqmVhfpVfYA8THA
 7MSAxnlBbJnpTImnwiXhyyO+WXN6V5qLnQj3Gpap5+0ryoMbWzeGM4SmlhLVqmAcRvcSwAFTeD4
 KaTqLLioLrcfXff8Mpw==
X-Authority-Analysis: v=2.4 cv=M/bYuCws c=1 sm=1 tr=0 ts=6b2297da cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=EUspDBNiAAAA:8
 a=LojKXSyci9O2TspJznUA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 adultscore=0 malwarescore=0 spamscore=0
 suspectscore=0 impostorscore=0 bulkscore=0 phishscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160055

From: Yadu M G <yadu.mg@oss.qualcomm.com>

Seca is a Qualcomm automotive SoC and a less powerful cousin of Nord.
Document its two Ride reference boards:

 - Seca Ride, built on the GearVM variant of the SoC, where platform
   resources are managed by firmware through SCMI.
 - Seca Ride Embedded, where the operating system controls the same
   resources directly.

As with the Nord SA8797P Ride boards, the board compatibles use the
SA8787P part number. Both use "qcom,seca" as the SoC fallback.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
Co-developed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom.yaml | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom.yaml b/Documentation/devicetree/bindings/arm/qcom.yaml
index d659fb0000365641e05f2cd94e6c838e5f09887c..7106a35088ee1e1d9610cf90037012323840b204 100644
--- a/Documentation/devicetree/bindings/arm/qcom.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom.yaml
@@ -1091,6 +1091,12 @@ properties:
               - qcom,sdx75-idp
           - const: qcom,sdx75
 
+      - items:
+          - enum:
+              - qcom,sa8787p-ride
+              - qcom,sa8787p-ride-embedded
+          - const: qcom,seca
+
       - items:
           - enum:
               - oneplus,billie2

-- 
2.47.3

