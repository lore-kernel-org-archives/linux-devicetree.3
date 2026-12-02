Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217159;
	b=wNBL8nMd8k6n1Rm/khZtdiWEzAGaNlbDGnyKQ5TtLnTSjON1lR27THEXmB+7aNCi5hD9
	 iA60Dvd1SRAqbEtiVAFWvQYoV7BpyabIVB3PEpHkjkx7NdIOnazHwV+y1nlxrlGxyZ+U6
	 NEamQVq+Z3gzUux12OgTpxsKoQvU2W6KkF2A+vgCOC2Omnu2tbecp75zlgtL+QrbTLIcL
	 lEfROBmDyLe82Ba6BMEZhoyRbNFrxBSkyULFn6kyeaWBdZDKNntZx7RteHTF6CmspJL8T
	 sjy+vx69TghsdN14+Noo9LyGBPBhl6FPKK8Cgq9CoRNBJlKA1zmcbudoif5/ubHGT/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217159;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=OG01p06tjtphrl+i0ElUiDKUPI93ka22G4ihcDxbE24=;
	b=IEFPlCFG3KpbNIxXG0+dI28jrjW6ajT9FxyPJGiUzLC0lS8Xrpo9rGLAkydD4001xesn
	 ae5QOTIrzGf/CMRYyD7IXjuV1Vuar+F8jCC2R+/b1XDohTCQoPJugxcywPsyDvj2hqJb2
	 gVP6UbCmxFWctQlPlAxxn7Rj+ggyPE3yz3dbk/owZ21PD1/2OHOE1SalOsVrezIsCV+UZ
	 phlTYOOqFzXfMHhwVnPzhA9yybUc3DrvHpxy5rd6uSB69ArpHfa60yEERA9YpZ4vfeXGH
	 h8omA9h0MgDbITUKjkgoeMjW1BtpDpsPUPcAfP96Pv8aXsLLrEmNEbG80as375XSVdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EXtJg5RM;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ko1RPQlG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D78ED606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 13:12:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D78ED606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=EXtJg5RM;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ko1RPQlG
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B5HAw4159827
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 13:12:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=OG01p06tjtphrl+i0ElUiDKUPI93ka22G4i
	hcDxbE24=; b=EXtJg5RMgo2BQVBiGiS2LXWwjHdRE1T8SrWk+Q8afK01tHXcTK4
	s1LWyCQvPj1oTxdMpwC46nBL2nDm3RISGzrn1iaxnm0vrIcAYPquea6Vls8ykQpm
	2qc+w+JqOoOkPv/bt6DP4J90QS0DMLNTZQh+/wamyoLb6HYd8KTRvwVYiKYS8q8O
	jzc0Pnh2wMAlCTU1fCofH8raTT7/D4g9FMs0g+LGjSA+f5wRHTYKJ88S3MgbRhS7
	p/FGDs+jUOdgRiW+GuTf3SthAZQ5lpY8vPSIgqKAvU4DrNH0aoSryv0w92152CHd
	RMc4k+PBKAm6e0clbuBraIKkRQnIOfWrMuA==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a0eae-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 13:12:38 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0f5721453so52651545ad.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 05:12:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796217157; x=1796821957; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OG01p06tjtphrl+i0ElUiDKUPI93ka22G4ihcDxbE24=;
        b=Ko1RPQlGiV081KI9ZqOZEZf8RUAyE8p0xjF4XQtHkZGvc7KNM3jxriTFseB9RpEtSg
         WDSEnwzMR6b1X166nRNVytbRXAD8qwU0FxKbyaC22nRVzETViYLU2Z2IHSIcbdcKBCio
         99EZyjWDEOhEQB3hZyPd+I+7EEC20e3ZbAYMQ9WNq4KWVwua30yKJe2DPaj+Mp4mw4vH
         eUkPyVVnzweRIfmhrWfqDxJqe0N9MdywURy4JcHmh/U97w6lQaWlQhnYlcc1nddGS+j+
         OLtZwFC3qOQOhUa/0hADwR3jUX2Q2XUoPPfmgpJPWkegy0TWYxBtdhO7PLjD4nUiFWqO
         9Uew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796217157; x=1796821957;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OG01p06tjtphrl+i0ElUiDKUPI93ka22G4ihcDxbE24=;
        b=wv9WU/ctTQHd0JOt6vDt9/6v5mhmM03EOXfVt0Q3b736KuXGTJFJjpLAzeVq5R3dwX
         iUmccmswTmk4uTQsf+pLoJaghR3etKkFFOnynIW50yr3gp9v9BSD3ApYgn9nY1W4OC8h
         pCbZVp1ad9jJ/wDlmQYtgWuVPZ6yc4Ey/HdiYNtpF08s15Nzn6osQq8yRnG3QVD3qpke
         gO1XJKuoIeJb2ws/mloKIR3J0DywJONNVTm533OTmw46Rwg/uNfWhX5tYoxuqNFs+rpR
         /bWhRkiDJ8PEp7YDRmEhRHn5tDMXuF+m/8abIh+r7gByVxS1dnY4Dd97nZGStCcBSf8i
         rnvQ==
X-Forwarded-Encrypted: i=1; AL+hErFkTz5RA6zKtpnSAEFRte25MTLu+rS1mvVgJh5Ct59f4kbXzrSuOeA2IH9F+ZKwutNv69qu3p2sWHYk@vger.kernel.org
X-Gm-Message-State: APuU4Z/UR132o1Lt+wyTKV1ylFyXAIanubbzjpF1J2XzAsce3u9qY5TB
	Yq7EWRDNNrrC28NLpBLGCxbdNhMmCCznz+PFcmMQnAOKCgT/vhpyaH43+lqQAkey/qrATIEMqcJ
	eMUGbHTqJnFYqeO2Z8AhvQ4guGH23pGieQS7OeOTn1ELRzvq1P3C/oJ2PTkcrrGto
X-Gm-Gg: AZFdTZfXDwaV5iwlBn6nsJai9llnfchyXifbkAbKL/PMQR/9SmqhcNn2Y+KzKXukg6b
	tQaKIgHRa5NvZ+2PucU8UIZvk0V4IXLocOpMwamunJ2PR2dOKupZQNX857HhAc7H2DpRdxycgct
	sW5tGjovJIR/rbnWlmmQAorF+0BUk5rSxgBnZ/laPbMKaFMOmqdWYS0GCA4EctTlI9Fi5T9OWAl
	MvZLf+jDY3Co9pClisYHyl28OT1isuLZ8n2oeaRpTjNPDPfZOGN25047n9pW10y5NHsiw2zy4P/
	IOSddGu2AWdzusNgROVoGhMB42RGvTxRIaCzoQe+6Kcvju62NJKa7bOR+WRk3jya/S20f7zM4YT
	10RoSvLH7v3U+8sMrC93KHMpGGsx3apG38I8ADoRtgCeCKkzr1loNBCw386++xf+OAbhwcV8O8l
	Gn+2sGDc8kftHqtJ/7JFPDgjlkmM5eS2Iu4ley+Q70OCmJLnfW96LeCFZF
X-Received: by 2002:a17:902:eccf:b0:2e9:77c0:c7ab with SMTP id d9443c01a7336-2f03f1277f8mr423204595ad.29.1796217157387;
        Wed, 02 Dec 2026 05:12:37 -0800 (PST)
X-Received: by 2002:a17:902:eccf:b0:2e9:77c0:c7ab with SMTP id d9443c01a7336-2f03f1277f8mr423204175ad.29.1796217156922;
        Wed, 02 Dec 2026 05:12:36 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f0d537a522sm130772695ad.47.2026.12.02.05.12.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:12:36 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-spi@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: [PATCH v2] spi: dt-bindings: qcom,sa8255p-geni-spi: Add compatible for Seca
Date: Wed,  2 Dec 2026 18:42:32 +0530
Message-ID: <6cb645210eab77f0e8e3a0132088d154f3f63e01.1796217152.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-ORIG-GUID: 4r3ny7rA8QJiOWjOZDxadpuHtz06rcwN
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b101946 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lHObh2IfMKzVuqTG74EA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MiBTYWx0ZWRfX0jT50dFjS63H
 5op8ET4HgwcfEsk0SN3rcsHAOGYEb+X4ttGt9HvRDhj5v+GyenO53z1IMn+AdIrYlFyO9fyhY1q
 ABRdBw/GSCs06qFcQaPGZ/Z+UvLRUnzcR80GjJdI/DKy/Zv/4n+WX3cX4BroiUVRXNzjObbwrVQ
 nqx5L1PUBkw3MWSWvBbpDUEM2WjR/GN26h4qjfNhC/myuGBIgm/9Fl+TqVUccBNIrtY4mLb9u3S
 pmM/w4GYhmLHu3pI/8sM59uD3l96lkhbjevOIJ9AAOVIOyWjAhf65bcHXJP/XboEGl6GqKgvIHL
 2yh3Qo8eL+p5iqHMyopn0ps9tj2qV+8IfCcGxm4c7gH15sJo4SLAdXVocCqCzSdSFLyekGZ0WqW
 5Iyark6ldbrHV6ZoQd7TZWhNhJdSnX8G0RX9HrSUC6/ZrZstCxo35mXLNteTg7TvH48/qlUC8Cm
 qe0CNn9PQLfKgun95Vw==
X-Proofpoint-GUID: 4r3ny7rA8QJiOWjOZDxadpuHtz06rcwN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MiBTYWx0ZWRfXwXRVQgkuayC5
 IWkEfPR1EZHHR34hqVRJlKy5z4Lb7xh/kjHGjab0tJ++I9ZXYK5EpJrURgiR2duJ05kgrlcjUSB
 Go0kVixNkVicT2JiVma29qaqdu0f850=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020052

Document QUP GENI SPI controller on Qualcomm Seca SoC which is
compatible with the SA8255P controller.

On the Seca automotive (SecaAU) variant this controller is managed by
firmware over SCMI, so it uses the qcom,secaau- prefix. Blocks managed
by Linux on Seca use the qcom,seca- prefix.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC.

The Seca SoC device tree using this compatible will be posted
separately, once the bindings are in place.

Changes in v2:
- Use the spi: dt-bindings: subject prefix (Mark)
- Fold the new compatible into an enum with the SA8797P entry
  (Krzysztof, Sashiko)
- Explain the qcom,secaau- prefix in the commit message (Sashiko)

v1: https://lore.kernel.org/r/358f1284a656582ef0ea0e2b7bc07224372f9fdf.1795517702.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.
---
 .../devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml        | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml b/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
index 33eddb395a0a..e8d476194d20 100644
--- a/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
+++ b/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
@@ -14,7 +14,9 @@ properties:
     oneOf:
       - const: qcom,sa8255p-geni-spi
       - items:
-          - const: qcom,sa8797p-geni-spi
+          - enum:
+              - qcom,sa8797p-geni-spi
+              - qcom,secaau-geni-spi
           - const: qcom,sa8255p-geni-spi
 
   reg:

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

