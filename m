Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796145824;
	b=HVvZb0PK5Oi9NsfnBd0i7dVzd/k6evQJ6CuP7rpmRmsisQQ53XYry+qYRnlc/JecO2Dn
	 AVNpTY6BJ6yjFTbLSyQZffWoQgdOApVM384N9OE9+Ga/Waj6TVkNkfRhO98haFcPLWdbb
	 dBSGJYLLr+HfagRF000FRE5EddjdQiz/qWUkdbCflu15C95ZkRkUl7UaatYXFLgNTkgNi
	 g57MqCkj8ZErm6KX0OkCl0oaLV2ZJc2ypQl2+VDz5t0K83xeutbxr7XDRsQ8sidIqrBqA
	 2jX+GNptpzQWzB4EmsEMsy4cODjFUhrMNc192F0j/0kWPQbE5Uh9sRKrnwxPe7f0CvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796145824;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=X9rDvYY7c5LXKv9mr2PN2F04bqgiGfaUB3MHQcB2+hY=;
	b=z3QofBBO1eda4aoiynr242CtLr6q3tWqx3dqKbShcPpCX7nmX1NA6vYGpbOfr0VsR2P+
	 b5y9iA/9/hjvwIkkpKtdlE4dQf5MnzeqQxMr33uhSSgYqupxCjPHzmP0G5c2ujAbipFPr
	 jWKTu2IkdwcC2nqYgizKowiOSqN7JMa3RHfmXnjcocgP27uLo9TR/bkvni/e3708hQvig
	 /RDgpcgMPzuMrH+n3A2DsLKVfNkHucRMw320KHkTebqpsl5bCSMVmuSw0jeEMzXKj8Vn6
	 w0Zy6AYdubSQlubtLHGWXPKIpnfm9wukz+DbtGbo05AIOs5OGz4IfWB/EhQGHrjMlQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ao1zQ8Hl;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="GE3nW5c/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B2ED606A327
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 17:23:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B2ED606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ao1zQ8Hl;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GE3nW5c/
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1F7mZI087744
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 17:23:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	X9rDvYY7c5LXKv9mr2PN2F04bqgiGfaUB3MHQcB2+hY=; b=ao1zQ8HllwWQMAcM
	Lg56TaMSPk0GWzw58gxju9UDHQO8vDkHAWAqGSzLgmI7acJMY/pDird5b3ZALgHH
	VPiZwehTO86JldRthSslApYcRr1xtEbuSh86cGaek4NLe09UztOp87uUw1qn0d1N
	KigfyvS3Gw/etcDk9NYm9gC2looEtdYZRH/iPFN2a9iANYD0y9yUOHkXAQBVLv1V
	ZLZnaPFcu+SA44OzDqxL9bqotg4uI2SEMpWr2nLYr8bBbrEmzfi6ddbce65N7RKX
	u3OcClrJoghKbPCp1SHuuXFQ6A6RRMCcu8jbQ3gipxYdzI+kXprlrn6E+pnnQECM
	SWyryQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9vw79njp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 17:23:43 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-341eff9e381so17511003eec.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 09:23:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796145822; x=1796750622; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=X9rDvYY7c5LXKv9mr2PN2F04bqgiGfaUB3MHQcB2+hY=;
        b=GE3nW5c/8KY1b7IThs6o0EUDwQCoDxNgbBrhVu0ZUSpcPwYcMIBfkMO4vsyfSe0Wkj
         AbDUiaZ4OMk+E9iikn1nNYijDjPYr+KPpveMwU7W8FqD6BQsW2S+cDAjvm3iZxZBirFi
         l6MfkLFFlN++ksUhN7INIPQkDHBN+mk4KjC9t0zjr40KLXQsZa0Gb44UEdnpKyC0RpVP
         5ecGK9NinY2tDwjTHS/FuTr1YwiOaeYUaPCCAet+KMdK+ZFHgmzael2x8t8vaKzfAj9T
         FJVsvauMreUswSa1SG0O/SZbQYl6OEOIsjCZdhCVy6P0RBWITHfUzCeMgZeLynnSV+3T
         tKNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796145822; x=1796750622;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X9rDvYY7c5LXKv9mr2PN2F04bqgiGfaUB3MHQcB2+hY=;
        b=QuuYhKX9xLFyEweJUr3SOAN7FsQe2V4I21BM0jrsA56oxcNQ+w4ncsSf2OPIeS4SU4
         KPIeOse+te4A/W9ZdPzmezFofupkXRxPn5WhuoS3RZTC+jQIiOo2xt30bAchid+aITQ8
         6mINN/58EMElvHPW8g4IbS/o46zHYrbdb77etP3F/33LUTcu1zyCSYQdzkwO55ekQGmR
         EU7nVVFQrye5YeVKvxix/7vE1klALIVJjKkvC0dKSnf23H9kJ+rI8O5lyov72rqUv4Pa
         OBWX05Dnqon2NWoTZF05og1eu6v9BeJqk/BdaTyQkgJQfDD/WjAYaL2nIJa/8nfu6oY5
         UOKA==
X-Forwarded-Encrypted: i=1; AL+hErGCajdYxK50Qxtf2RNZp+kl+aliZ7Byo00y5xhB0IKAlOndFqjRVi/hcpqhWp02RshrV1KsglTo8ac0@vger.kernel.org
X-Gm-Message-State: APuU4Z//K9DDUxORSFZzP1VY/AtNNLcszg4wLBWjcAYIxtQOGRAItG+5
	CanFQUdlqDoIzfdfDO12HeBux4dbj6YuXQQnnrR082JHUZTUYoAmxy3L9s6Kd6u4osyuqFeiQ2h
	VC4QFKWRiyMaVR+uZPiwcqKIJL260tBQsxFrQS4aqmeUOYSua3lYyZHC5Vy3MauZU
X-Gm-Gg: AZFdTZdcDLBiRvoeR4gAvxDwoZ08KOhJiz9+h2/fcMUSd3/xrApZNWOEx77aKl+q2RC
	Hb/rJeTxSfg6odNIoKN+LR4hxaFz0O8GiCWYJ/71eWflP42SdZm8XEOKqlFjMiKP/E89z9OksjT
	7VVc3ToOSUi3EcKJwWpeDc+ghCaKmJqhdq/1EGiI6Dz7We1jkv6myj8yvl6bm/BIoUMkm8fguJi
	QgCmE8LGEnKpcIqE3QIPeyY2qEPLK8AgEfYurUDJdIzXyShMV+/n8Isp6HaQFGoX6+PY5HjVS3H
	W/kOIo6lONZhsqWGX3lCSs7qzJnDT6Z6pazZ2PinyvzuFMH60em/p2HMCkxH63P1LayZyIl7gtE
	ceTZSoN0W6PwPsKIrvSt95z7Ymopox79L63vSguchFEDsMZt29LoLptRqPgNsUUieBh43+YJ1ig
	==
X-Received: by 2002:a05:7301:1402:b0:375:ed63:5f12 with SMTP id 5a478bee46e88-3856fe564admr41301231eec.22.1796145821996;
        Tue, 01 Dec 2026 09:23:41 -0800 (PST)
X-Received: by 2002:a05:7301:1402:b0:375:ed63:5f12 with SMTP id 5a478bee46e88-3856fe564admr41301197eec.22.1796145821278;
        Tue, 01 Dec 2026 09:23:41 -0800 (PST)
Received: from hu-tdas-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385646633d0sm189800191eec.3.2026.12.01.09.23.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 09:23:41 -0800 (PST)
From: Taniya Das <taniya.das@oss.qualcomm.com>
Date: Tue, 01 Dec 2026 22:53:21 +0530
Subject: [PATCH 1/8] dt-bindings: pinctrl: qcom: x1e80100: Add gp_mn
 function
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
Message-Id: <20261201-gp_mn_tlmm_x1e80100-v1-1-28ff4074e09c@oss.qualcomm.com>
References: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
In-Reply-To: <20261201-gp_mn_tlmm_x1e80100-v1-0-28ff4074e09c@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Rajendra Nayak <quic_rjendra@quicinc.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Jingyi Wang <jingyi.wang@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
        devicetree@vger.kernel.org, Taniya Das <taniya.das@oss.qualcomm.com>
X-Mailer: b4 0.15-dev-aa3f6
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfX8+kgqYp8ABoS
 k/1bTyKJGvb7KEHhMGu66QT1zkSj+z5bqWKtXqhDqn4UD0UR3Pck8nkbi6P8asES2vwiu8T8j9Q
 IdOwBgLv/N7DIC38EPxrP2PCOeRoaNKiJDDP/HkIHmOFCamyzz7YtFXUi0Kwi1m+gK2CShPW/DO
 GTsBYAkMx6YFAWgSiCM2A3mVbgIa2jsKv5fxC0PqMn+9UYc4Nq5gYWov/eTbfFK+eQQl2+proje
 LC3WKT3epgv2g4daO2JxUgUzbE6nrc7ukNyqMVt1GVnTo4bp1aohivN1AV9fzBl6iY43llOEUmm
 DxyO2/ZMAG6ehbSdOS3+QruZ2Lo//eg2Z51lVFJEpdrbugAJTU3zbs+jEuDWfUfOa3zPpViqk4J
 P93sLcmvuaU9qlQxuHTYqpkY+CjXuhcHHuJANdaTDJfyCzXJYh8/dbie5XW38hfnsFNU6jYfLSZ
 A5T89McVw0q6cO46zWg==
X-Proofpoint-ORIG-GUID: CYQUQm7uR6q8wBOBJOu8teb6AEauq09i
X-Proofpoint-GUID: CYQUQm7uR6q8wBOBJOu8teb6AEauq09i
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA2OSBTYWx0ZWRfXzGa+BWHJnZvh
 /slA74Ax+CpMNxuoJN9CI/+aDg32wwSK0hpg0QMp4WlaOw2gNv3uH3ct/m1YNAVIIKj3xf458l3
 0zg/1R9saDXnZgeYh+yePAt5HiI/FSo=
X-Authority-Analysis: v=2.4 cv=AItH9idw c=1 sm=1 tr=0 ts=6b0f029f cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=UjB9yfaNzMRy8ciR3xkA:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_03,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 adultscore=0 lowpriorityscore=0 spamscore=0 suspectscore=0
 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010069

Add the gp_mn pin mux function to the list of valid TLMM functions so
the GP M/N clock output can be described in device tree on the Qualcomm
X1E80100 SoC.

Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pinctrl/qcom,x1e80100-tlmm.yaml | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/pinctrl/qcom,x1e80100-tlmm.yaml b/Documentation/devicetree/bindings/pinctrl/qcom,x1e80100-tlmm.yaml
index a1333e0743a9c88971cb16dc0a44b5ccb67a9d34..81b3399e70bacbf80e3c21c0af6fa29c06464be2 100644
--- a/Documentation/devicetree/bindings/pinctrl/qcom,x1e80100-tlmm.yaml
+++ b/Documentation/devicetree/bindings/pinctrl/qcom,x1e80100-tlmm.yaml
@@ -75,7 +75,8 @@ $defs:
                 ddr_pxi2, ddr_pxi3, ddr_pxi4, ddr_pxi5, ddr_pxi6, ddr_pxi7,
                 edp0_hot, edp0_lcd, edp1_hot, edp1_lcd, eusb0_ac, eusb1_ac,
                 eusb2_ac, eusb3_ac, eusb5_ac, eusb6_ac, gcc_gp1, gcc_gp2,
-                gcc_gp3, gpio, i2s0_data0, i2s0_data1, i2s0_sck, i2s0_ws, i2s1_data0,
+                gcc_gp3, gp_mn, gpio, i2s0_data0, i2s0_data1, i2s0_sck, i2s0_ws,
+                i2s1_data0,
                 i2s1_data1, i2s1_sck, i2s1_ws, ibi_i3c, jitter_bist, mdp_vsync0,
                 mdp_vsync1, mdp_vsync2, mdp_vsync3, mdp_vsync4, mdp_vsync5,
                 mdp_vsync6, mdp_vsync7, mdp_vsync8, pcie3_clk, pcie4_clk,

-- 
2.34.1

