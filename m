Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999260;
	b=I8bGdom25Uw29xe2E0vfWhMFnyXY8t46nxLlVEVtu6i0+BkPX4wPeZY7Y3Fc6NqmfoXf
	 obSqRU/EMBy3FDbrF+/H+sPfrskGWE3UMs+l7IqHCgFHZTpZ+BPb6V4yTY5vOH7xbd7+r
	 bA7sjLOUlmYQf07uW5Sjnd65l9rqOsz1rxIaEzg5FdF3igmLUARBYXLxaH2CF+oDu2AN1
	 cSesPJKRRgPLdUuNn6Kk3/l3H8rjV/MLPL6M6ineOesaYdaXraEqnOdKp8Lzpxgjpy9t6
	 V5n4fM81mZ9FlpI++QcFa+sgqJEn0vxPGCYV07sx++CTAK36ZMzGLSoQtSiJnzK8Vaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999260;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=BJ4cOF4C0vQ9PeIKR8BzinauxTs9XVJ6gQl8BJsN/b0=;
	b=S1Rzy4A5D6henbXxyTRxCYK1ESzeCBElkzgtLkMv8dseW71wdmRCSM/D56yRVtoFPLZL
	 DfPNliU840Ya44URl0z8/+ew2BWBsUllBsBAfsvkQujbLs4Se5QHy0OZ7UxDGavuy/73e
	 B4lKC18DMDlMlRh2RV2j+VpuFDhGUIPYofZZDiKmykq74+esKvy/TPABY8gZwYPmH1h3m
	 zmdGOwiDLFUG3yIXFC7Ufmlrgkh1mpKgA4EEtKLFCClHrFEdghIImjtVngUK/QZl/XsBn
	 JWj7QEpXRpDYdascfz99+zyMMIIyhpopYqHw5GpCw+dqLjrdeCTd9X57q9cAgmWevtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DyWNn3aR;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FekN4SjN;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64F40606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:27:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64F40606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DyWNn3aR;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FekN4SjN
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8p34q130684
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:27:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=BJ4cOF4C0vQ9PeIKR8Bzin
	auxTs9XVJ6gQl8BJsN/b0=; b=DyWNn3aRnNpHlCriycn0LkYibuNfvuoQY5o3MJ
	5B91Sedt334Ga7fT5KD0Bn73pzxKNioiGSrSxdIoxAiDKisIkjPD9Y4Dd+lPMSkI
	YLYsQJNT3lqvBAn+wptRfJ/ChKCpLefS0i/9QeeT/KfoDHWc1UvMc7V/ZOCLATaC
	qCCW68x5iUxmK3PJVNdtPSH70SPvOPp/EIBQx4jUzzMXnImPkCtGVpSfmRkPFjji
	7QcQxL97JDyuTcWokewt2SjcRs4GhIk1Ez+ENAew08D/1URgy9Jv0q185RyVuQ+E
	v21hVOAV8sAMtbaYwe6wsQrIiO4j0geaZSwzcYTkCgXgKOhQ==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com [209.85.217.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt8hmfs-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 14:27:39 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id ada2fe7eead31-7d57f6ea49bso285567137.2
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 06:27:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796999258; x=1797604058; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BJ4cOF4C0vQ9PeIKR8BzinauxTs9XVJ6gQl8BJsN/b0=;
        b=FekN4SjNI8NxbDDOcllikVlqt+QYegCbtMYY/9XjDqEwdAu5r1lemaJUpSbYPW7jyU
         WX7wY6bhwYYF28gzPddnq69RmZysP0DzuA5ZencZR9L/gpXQIhaA/Yl8RHkws+nl3hzm
         aiI+3HxtMTXw+1oIUww0vbpi7INVAwRW5PijJ3Th9oKzbQOk5E4sWrWI+SsIm1KR6I9S
         HN2BnNeJK4+JKmb5HguL+M9KRKmA/Dls4qIKAt3Wa25iEdXKMk5No1i251OzgijXMzYz
         gYV22+dXSUFODH241TJIEt02s9CEZxxSD24ZaXM8SPTLp64a5+N/XavuOYyK9D9qGiTa
         LSNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796999258; x=1797604058;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BJ4cOF4C0vQ9PeIKR8BzinauxTs9XVJ6gQl8BJsN/b0=;
        b=GLrVhyYmcJ5Ilu9J3WHCpDqyMt7nKh5+2cIvOWsmdd7smY+yWG9hf/DOr4BngwqyZQ
         22w/bcPUCtn5GVDCVC0HQDpr3AMBoh5Kl8f+u2GWqRGnkkQy2gFGKAo6RzNomr1pxc7S
         v4R0eFCLWAqNxpUV+jmee37SAJ8M60Tm0c2oVXF0KA2hZNbzACULevfMMt6AcCTZL6dO
         f1SV4wKv64thwRl+PooDU6AoBGoICDtCsulkS4+Igef/yTk92dIE3oUYvox4gzFakgNe
         NX2n6OCPYfNMtCvF/IGS3sSAD2AR+IkhXM/TGWvC2qcmuTZV8Q1e36XMCiO4L/eQb0nI
         K8nQ==
X-Forwarded-Encrypted: i=1; AL+hErFAxOQqUUbGFr1woYetSA8gMG9PUdryoMQ8BBQryB/6be7J9M+U776O4GmP7kfrThQcfJH7m5+NCZX0@vger.kernel.org
X-Gm-Message-State: AB4q+uG3LOoaL7bCQ5btJZ6i9dQjOOhBBnUY3wHCsmezOMQ5oVbhKGnb
	RfK43UW5nXDnHmBoNw6xE4f5jHnI9jtIlOQtt2BwQkLr1ubv2IfzFbqVT3/e7zJmHyV3QmrID8j
	qLPn2hxr/ZfInP98mA6zfrncouQZTEdfrqrncEFBUjwFFyulMDwHBZpQ7w3qEsxS8Tf7wGltc
X-Gm-Gg: AZFdTZcb3tpfaOG0AwC56IzlJKEvL9OzKbGdTOXwiDdCsaqUHGqby9OlkcxPOHOd4Qg
	MrxOdoCVRjboPgNrI0TbOMo9zqRiqtwUW26i4nIHAIV1y/gIWXWLhkKAYGTzrGstdKXVz7BIL7F
	kRkcbEYI1h1Lf01yFoIB9Q2OnV1ajI80FtrzTF6MhnWvesO7mHMoGBBij/swyI/FIt+J5vEVvQC
	Ua1DHb6xEQqlndb03sX5YtoyiVOPAqPP10CwqZE/RMbibqOpIfGm0VGFOF9S8spxmkltAv2GSHo
	fsPoFiS2T8xoljC5ISrI31RgeS+/p8QcrHnxRH1JITO99DOxME9SJtjCtFbjimuO5txP9prSGJs
	PJI1fxwHG8K3VDA1hx9PVxDXjQKl8J0+khzB5J+gYjexdE0EDlyIjFAhPv8K98CQXwD81MHmy/B
	ZxEASS9tPpBH4UWxNpPCAnncqYVch2VjxGPRUX/+hEKBN5WVqtk5ovrmId/KUtwiUoraYPNVoZ1
	Q==
X-Received: by 2002:a05:6102:a46:b0:7d2:d45e:5c9d with SMTP id ada2fe7eead31-7db731f35eemr2174448137.13.1796999258262;
        Fri, 11 Dec 2026 06:27:38 -0800 (PST)
X-Received: by 2002:a05:6102:a46:b0:7d2:d45e:5c9d with SMTP id ada2fe7eead31-7db731f35eemr2174417137.13.1796999257704;
        Fri, 11 Dec 2026 06:27:37 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a7824d4sm49268555e9.7.2026.12.11.06.27.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:27:36 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 15:27:34 +0100
Subject: [PATCH] dt-bindings: soc: qcom,aoss-qmp: document the AOSS QMP on
 Seca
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
Message-Id: <20261211-seca-aoss-v1-1-6c9c0bd3c7a2@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAFYIHGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDI0ND3eLU5ETdxPziYt2kFEvjlMQU42QTY0sloPqCotS0zAqwWdGxtbU
 AHxqhJFsAAAA=
X-Change-ID: 20261211-seca-aoss-bd93dad3c439
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1092;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=6bZyIowZN3w/aFeW7qg635GtK/OA6xddZKFYUhIAbkI=;
 b=kA0DAAoBBZ0uy/82hMMByyZiAGscCFij/28sqqJor1xdUyjaflY2tnfU8j/n6EZUMzabRMaeV
 okCMwQAAQoAHRYhBJHlEy3ltUYde6Jl/AWdLsv/NoTDBQJrHAhYAAoJEAWdLsv/NoTDXtgP/0Qa
 kqrlb+5/Zq0Lq1rYXgUbS+ug9/molHIHKUkYuKkSpfP0oQgiAVCIQ84hrTzfxz8Z300HpbTwyil
 7O45WEDeGecvqTwwHR2Gu5zx7evHs32xpOY0falYIiE8AfSl52Sb/Rkm1K9W4gMtv39hG+LCWoS
 igFfEKfISq6SMT0YMBDcm5WhJABX4Pgf5RdubtmFYrksdbFmWo68sDqeIf1y/Ma1yUyuMrm1tam
 vyv4W6REQa4XI5xX212vZ9x5lFK6a8PNGDx1Bggr5dpphOXIo9sWeURrjiXFlq9xamSW5UeHChu
 bK7SlI+6dEC02YR+8eTgc5xkVbr0L01jFEp11PiTW3ht53xwR1GyVa1udevTEiCvMgKzxp9Ffqb
 c7QNP61Fwc06KmtTcDOHmYWP6FxZVHeiXESlhAe571JL0OWJxQSixJaG+rxkVTSxeYOZ4FRv2wv
 +BYBkwW7nqs+mjNfQlSPSWSlouJ0DdseojV4aqK6d+A1OaxBvFicz4qurW5ed9KglO+lTwIMinU
 qBBM1DhGYMNRqky9RQPU3tv9Ada0vm5BjzGcxPeT2NkJF+RGseshJby7Fvtxt2Ax9QAhW1iebEb
 2dPD3JBBH27EAOggBGVnfjXO89w++qG51O5eUCYQd8k7juxNM/itmXm8cZfqplHxKNMbgWF/2r8
 geRV8
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfX27aGSSo+PPy/
 23x0MWDgUgEmp863XFeO8MOhMtNKAv1tBE3w7XhuT7FF2apzlK8t/j+t58U+DSCuX2Rr40I1XLO
 yowdQhLjUAmUWhbVvJllIw5ihQHlG+JcRy7L4oBxJbkL+OzWURfZxUQ+6U4hcJMUXNeWsPeMA5g
 vEjiJKz5Brwz29yEpaRLH29LtEwE9uukC1dxuSBaFagKcaOLfhP7jPuOsECOLn9CtoAEtO7d/bA
 Qe6K20ZopKZBbaC8evf0jymd5w8mzmNoh9SmlLTKliI4VBfHhSjjAaGCqtvXAxcD7h5LgURaiTn
 WEQSaj6sc7U1jeeBMcl1KqxKyS7K5Ki9UfqcMO28OXPfBTCXyiLXH1ItYacWaYN3yvLXd2xqQIb
 8H8kmHqOzJivc7Mz2GYZmCMAJntrc7e+VSI6ra84VwiGr0a+hxRYV9+Pw3p5fPgaeqRtyMNP88a
 ISIvkoH8qkxkQd+TMuQ==
X-Proofpoint-ORIG-GUID: U8PuweIWKY7IG7mH_JuUmyDQFFwTM222
X-Proofpoint-GUID: U8PuweIWKY7IG7mH_JuUmyDQFFwTM222
X-Authority-Analysis: v=2.4 cv=LfOpeTfi c=1 sm=1 tr=0 ts=6b1c085b cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=pbwIWac8hWl0tUml8tUA:9 a=QEXdDO2ut3YA:10 a=ODZdjJIeia2B_SHc_B0f:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NyBTYWx0ZWRfXyPCq+FurxVN8
 9rqGsQylMzQD144AKtSHgxdp/RKd3Xc6LI17NQUSRwwXHs/cGg55Ix+3aXCafc9ZFJbLWtByXjT
 YZDI0IgdZC2H+ivDyICo2ICgi3mBv4U=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 lowpriorityscore=0 suspectscore=0 adultscore=0
 priorityscore=1501 malwarescore=0 bulkscore=0 spamscore=0 impostorscore=0
 clxscore=1015 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110057

Document the Always-on Subsystem side channel on Qualcomm Seca SoC.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/soc/qcom/qcom,aoss-qmp.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/soc/qcom/qcom,aoss-qmp.yaml b/Documentation/devicetree/bindings/soc/qcom/qcom,aoss-qmp.yaml
index 6a817a1cd3956f199f9cc1e6ff9646fb35e0cdae..85744e31d69183baeb903fb4c28eb70e96f6a12d 100644
--- a/Documentation/devicetree/bindings/soc/qcom/qcom,aoss-qmp.yaml
+++ b/Documentation/devicetree/bindings/soc/qcom/qcom,aoss-qmp.yaml
@@ -45,6 +45,7 @@ properties:
           - qcom,sdx75-aoss-qmp
           - qcom,sdm670-aoss-qmp
           - qcom,sdm845-aoss-qmp
+          - qcom,seca-aoss-qmp
           - qcom,sm6350-aoss-qmp
           - qcom,sm7150-aoss-qmp
           - qcom,sm8150-aoss-qmp

---
base-commit: 0caf783ff13f7742f816097f9beab830026a5983
change-id: 20261211-seca-aoss-bd93dad3c439

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

