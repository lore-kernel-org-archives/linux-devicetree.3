Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796216508;
	b=wMFqjZuQXHHyu5Whejtv1tprSnqdN7rTF37cmGP7jDyrReZHJLg0KlmUr5c0g+b2aGHQ
	 8/jkYZpFu7EPLur22u52CUI044f0kRSV0EbubOPzNf+W47+JmKXbbLdwlnmaDMxGc7sXE
	 7/8lgE0c/FYiBcwTQx11XhKUM/6B7m8VtVqfTzXoubPybupGzMHqCESyu/FHPmQiOlQND
	 xvRX1XaeyINx9hYMkogSDVKKbzbEH7wJ8eZFQ67gLr4LKz6KL2Pisufegy/3/+YFavde7
	 lT5AQlqiCH86QOVDkBpFvddksXsHzCZqHCKliK5q6ftpGLyThePYG17PYaYqzOmdwaw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796216508;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=h3Vl2Z2yhMXgBWdpH+xE7qE9/mRzx0qU897jDMo5+lM=;
	b=wIXbpJpnS1JQHylpOAPkrbmNttocw3r+g6t8JrFgPi5ogU0dgK9XLK1736ePQdnvutr5
	 ODi+E2jP+13TkZQvWaDhjK+x4lvdJiMWO9YiEegEZsGwjIQ9+t1mXnDX8QkAqXzaHClu3
	 C+kifEHbsDTSW//cDUrKJLnO3HTuI93gyvY+Oxx/S0iBZGBdXBmCuuFpxlnD+Se14uami
	 cVqInZ6L4G/o1aWGSdTKPDcWg8iE57N+sULuYgG+R73bByPwMzOoWT+wI9PS2vc5j+a4p
	 Vwk+MWBn7Xoyu6uDP/w48qr7yld2GeV8Z2/fAjZUFlttbw5tWg8IjlZqtcxwb8xvquw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oAYEe5y6;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eJuD9tVP;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79E87606A322
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 13:01:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79E87606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oAYEe5y6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eJuD9tVP
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B2B5It84159922
	for <devicetree@vger.kernel.org>; Wed, 2 Dec 2026 13:01:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=h3Vl2Z2yhMXgBWdpH+xE7qE9/mRzx0qU897
	jDMo5+lM=; b=oAYEe5y6lZTJ0v8go/JWxP2J71U1F8aSDcNtNNfL9D50DmoJn9x
	OxAtiioPP8oWEyE5eB3z5e6xHgfAl1F/A3oUeYjzio02ayHqQA1Nd1V5zk5aKJ67
	fHk/juWce4kRBjogLo9/BLVMVvIJ9EQZpJv3/ZrWfLATIl0c+1wvezQz6yqP0Ebd
	TGymO6jnGsLNqAExyAGqA81eWj+uYtk4pPOx4yOhta+UgMpxgWkCx5RbpAwRKmD0
	i7TOqrBWTVxZGxghC2VqIZlNOiVehS3XhZQGb0l0zjpN7YZPUMhcymPmHMoW2Ntn
	Fl5h+OCsUUuLHycUCSv3wL4ZDG+GPCQGYEQ==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jaj5a0d2w-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 13:01:46 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdec55db650so3305194a12.0
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 05:01:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796216506; x=1796821306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h3Vl2Z2yhMXgBWdpH+xE7qE9/mRzx0qU897jDMo5+lM=;
        b=eJuD9tVPXpAcxAUAIYxWLxqjZJC0mxLhMONXoxfr83UQpr+BQUl9aYW2QWy1trkHGl
         TpuOpjFJ6NVZXr6QKlA3D4pdHGCLXUuX8wNMxniXBTY53QtEUiss7AhHWhg066LHqIye
         kIMMHlUXrPDAY1bCqJeA8AfUK1M9v4/mQSuzF46RZsbQPG/A9p/TUbBQY65ZY6WaJOpA
         is3d+ooxjElZ5vCXaiaHyhRRlH4NjyazJWCJxHDAyVeQsJGKHvtGVbliS7eq7VR/NrBG
         MRn0CWfmzitbMbGtB/ZIkURJHITMHHkSLOkcHNWC/gV4sOa3bBSska3/aJ+ZpMnkQ5VV
         PzDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796216506; x=1796821306;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h3Vl2Z2yhMXgBWdpH+xE7qE9/mRzx0qU897jDMo5+lM=;
        b=hloqTk4ZSJU0eOwXzZM2FCY8EthC5+WIduMt5GroyLc92RUVWHCvePe9OwVNal9dvm
         2u2QmkxS+bDg0hFyDZTECzOIVgFThhjYl+FWcobD/JFAUDVMbY7n7Hwwo6js1ArKcqzv
         sXWl7Ww0IaKay4A1S9rBeNBVZ7QsolzE/eYaF8nY8zLnLUEJgIFcIa5hE7HznxeDqwoQ
         Y/YnYFqql7nFlxKmhNozrdJfHZK57N+NRxPrg/P6LSlQGc5cj1sUnNL2tVXzE9n8pCNS
         vVHmfQajlyjIdaWrmGzrP0Ib/cC6gkRfn27xE+YfOt43qidmseINB6vLSMhliGLjm/MN
         0oYg==
X-Forwarded-Encrypted: i=1; AL+hErGkWXxd7D6ZqQ2PiLUnAdJwvDbpYN3jMJBjjpJW+PRDv+UkXoO4P+9rW7Ngit+KaGOa26sBrPze5an8@vger.kernel.org
X-Gm-Message-State: APuU4Z9vyqRYmsW5ikuajv5ZGWQJNwEKLu7+kpoltf8h3SFYgaM1bbrc
	OZP5h6/RFxmL2uD1HCOb8/C6YGBlflUvZGQGhQjjh001K6DdRivqd6Mak/tfcha+g3ccFYEh6Pa
	uNwrauBIxK6HT5DixvPzLhuDdFzqFvJkRtHJQPjs3BntD3Qdu4dyUGXmHslapi+eL
X-Gm-Gg: AZFdTZe098Mr1Gk3TmD4dN2aic0rVKLyFIjHR2ankscorlNIZeFFqMfZ2SRfGsTEfcT
	TaxV+Tdq7D1/bTNqHnknyUvpilGE4hLjySy1kjgRMkz3zJWJo1lg2NkcMqyA68LyxVImuv60rBM
	NL4hggRre99RRaCUMvewnrD+8GwbZH5D5n++mZ6nn+0xvHAf/Kb5DI0YqtkGR9BkZFAWGoUYBBN
	BcsvCXQc5Na1/YG0HjAWYmp2IvsYwQ6BkFqWeMK+0kUF7tkes4mP577ISHzq/OVKGaidHVvWrss
	Oqf/FSg+6XfjLFLVfCJjk/j0f+hUhiVaw90vspFhdaQknf8vU7bD/WhY/PKZT34xd1c+J2xr92O
	uJOEoG6nyqY6u3KaGhRvMo8Rdgzb1P7xW4tlsxX9FvATrKvB60lkn5cpp7PdR3k4+iIcWByze5U
	bTY2BsO01Q4WCOdHa1qYQF5nriT5EYYJQabNbcF9j9e0WCcA9pGmGh44Q=
X-Received: by 2002:a05:6a21:8201:b0:3f5:ef59:3aaa with SMTP id adf61e73a8af0-4014ae81ebbmr47023376637.16.1796216505827;
        Wed, 02 Dec 2026 05:01:45 -0800 (PST)
X-Received: by 2002:a05:6a21:8201:b0:3f5:ef59:3aaa with SMTP id adf61e73a8af0-4014ae81ebbmr47023247637.16.1796216504577;
        Wed, 02 Dec 2026 05:01:44 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-cde6cfebdbasm21976705a12.13.2026.12.02.05.01.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 05:01:44 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Andi Shyti <andi.shyti@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-i2c@vger.kernel.org,
        devicetree@vger.kernel.org
Subject: [PATCH v2] dt-bindings: i2c: qcom,sa8255p-geni-i2c: Add compatible for Seca
Date: Wed,  2 Dec 2026 18:31:39 +0530
Message-ID: <ad89d2a93fff098d7e87be7c8d978adf02538b86.1796216499.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-ORIG-GUID: wJZYyaRqqCK6tEOuG1w-2lHWCtgp8WnX
X-Authority-Analysis: v=2.4 cv=TYYDJhQh c=1 sm=1 tr=0 ts=6b1016ba cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=lHObh2IfMKzVuqTG74EA:9 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAyMDA1MSBTYWx0ZWRfXxhXgDvMAO/mv
 Br5NtiQ5LT2kB9TxHWQ6g8gjP0Yjtpt0H271ARnc2su4dJ3+d1w16vhdMezyBCQCzDHADRLI5cb
 BbKY6jtKTnSz+j/O/4ePVXe29x4wZCPa4G33dQPo0DzaVwgl4olhpjl0loELTqh8khW5w6oyUOy
 iIZ0LWMO6QfeQNyecyTxjvVz8fby2CQA1OdF/iQrmj4J0Yf1xMtlWhlbtPPbOp1wMc+YeXOREiC
 60B5zYoAy9RJl900uVz/DvySe4bC298QQFpnuEQOEXXZD7lbgM4gJidEhegLCIsa6Rkh8F3IksT
 iRltRg7qT6hkkQzJPFMKtFkltIKzTJx7ogIBW5X7nATcWraLE3F3cExllJIuUl1s2g48HY6w2X+
 tvKEI+JiynoKNpdDhQAr0x7n8A26CWed20LA8kCj1Z27PyXFGvOpn5IO+IBzFg2m3ryIr4Pj2GI
 /d9noIqOYNP5QJM+N5w==
X-Proofpoint-GUID: wJZYyaRqqCK6tEOuG1w-2lHWCtgp8WnX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAyMDA1MSBTYWx0ZWRfX9A6EHO1YlRp0
 oPTH1aKhjmVUihYyEYNC3ywToAmOqpyQQg+sDHUlDWVQHF+xaz5+fgYUXitTiO0C2uR4ogBG20o
 +53IkSnu3Yn4F4XcCeMaBHjozOhdsEg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-02_02,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 impostorscore=0 priorityscore=1501 adultscore=0 malwarescore=0
 phishscore=0 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612020051

Document QUP GENI I2C controller on Qualcomm Seca SoC which is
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
- Fold the new compatible into an enum with the SA8797P entry
  (Krzysztof, Sashiko)
- Use the qcom,sa8255p-geni-i2c subject prefix
- Explain the qcom,secaau- prefix in the commit message (Sashiko)

v1: https://lore.kernel.org/r/0439e03884c02c9edbec89132b526aaf8f54ae23.1795517696.git.yadu.mg@oss.qualcomm.com

This series was prepared with help from an AI coding assistant
(Claude). It assisted with review on the device tree, bindings and
driver (formatting and alignment fixes), rewording commit messages,
and running the validation steps (checkpatch, dt_binding_check,
dtbs_check and W=1 builds). All changes were reviewed and tested on the
Seca Ride board.
---
 .../devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml        | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml b/Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml
index 04caf622b3ba..ffa2e85be59d 100644
--- a/Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml
+++ b/Documentation/devicetree/bindings/i2c/qcom,sa8255p-geni-i2c.yaml
@@ -14,7 +14,9 @@ properties:
     oneOf:
       - const: qcom,sa8255p-geni-i2c
       - items:
-          - const: qcom,sa8797p-geni-i2c
+          - enum:
+              - qcom,sa8797p-geni-i2c
+              - qcom,secaau-geni-i2c
           - const: qcom,sa8255p-geni-i2c
 
   reg:

base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
-- 
2.43.0

