Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429883;
	b=TbbNsU3/q/DLPBJt0wosjEmN2ApSxRB/dpTdbMfXDDVj+2wpLO4AeTO1yPWVdmd372qw
	 qXeyklhRlFCQG1ALTIzzfCAhaVpMkiICjDB3yItznJElmG81+CuMkALp+Uyotky4THs2D
	 1ARdUjuV46+GmmAXHeS+qSehK0DAc5QG+9DHcJuaTTiKBFYMitMbmJiUzqHB66PLcC5uk
	 fmgUeOZKwxp/QnyGVPQ5RoL+IMlKV0NTn11K3jP1PVsm+vC8N+Lw6l+SJ5ySmDII8XqE0
	 zvxZay/lUMq+GM2CT+aJTuNSB/LO0XQ8QKAN8ycJgvU9xjjR419TboCRAzTF9zc+e3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429883;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=rXK3n7cBicDDFyF4Iay0QVv23DBoczlp5i2tQLn2ceE=;
	b=SyLVUktxm6eOIOrgaBcfG0GWM5Qq/kBZjiooyAaOQHHh6diUU7h1baMkVL9vfx+c8IdF
	 G3sLv6hjMtSkezT+1GIqdCVpBKZsbdA2cOI7YJ6MhGz8ac4b6PtCRBaNhLQJhy1Wii/mG
	 0zFtFsWz3gAWkz84gqdrAXUxNMmMjMVcuyfENVeJ7eSn3FEA4ti8oYyVwThJpyNkyqM1G
	 yRk5VjLVWOr70DUHgbmh/yWLlARom2LJL3wyoj0aVB4iZiMQBHvIxtgO2TYaiNfX/ABBk
	 /ebwblLaCrD4Fvea2d02Fqr70xA66xitIF012XQASCSRSjFSlR9adCGOICjGxGnEe2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QDGXBh2b;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ReR9fK1K;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82169606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:04:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 82169606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=QDGXBh2b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ReR9fK1K
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BGBbF1A3909898
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:04:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=rXK3n7cBicDDFyF4Iay0QV
	v23DBoczlp5i2tQLn2ceE=; b=QDGXBh2b0etsUNO3PCXQ0GXqrar30jpSV89U+3
	fiRlb7UbyGXDukl0bTHG7PqY3KfmVBiWCh1bh3ZQJEjhYGbcw8lpvcqFiZ4wrVzv
	8AKzlpTn5tPA269LJPFe/BM1pnsVifOoH/xP9wtt4YPew5TmtY25PD101HFk9TuS
	D6zoaZunX6JS9o/DlDkiLrB8zM4cXDr3QstHoNwAmPDBmBAjAyAWHM6AeRVnM0QS
	lBIye0+vav2MSglDUbo+yR4V9Y/ygH96zsjx4+t+sjCcXORjhvv3to0OXYU8+cQd
	pA6Z1wXsyw6yBvKWKBTPJ/kRnC3GPPYPXf6Ce/pbmYTq6VIQ==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkgmh3244-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 14:04:41 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f01759ea54so31935e0c.0
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 06:04:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797429880; x=1798034680; darn=vger.kernel.org;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=rXK3n7cBicDDFyF4Iay0QVv23DBoczlp5i2tQLn2ceE=;
        b=ReR9fK1KzPe+22FWU/FfJ0yuEsFBf3ou4WzneBcKWf3qPg8x96pGN7yFNotRU4J6a8
         AbAhnjnzyRVeRq2xPvrdc6TEujH0SIK1LSrlCva3Nj1XMkVL5qp2+0sKmkMeQgcM1nvK
         1rA0zGGwNLHNLEQ10GbmfcAjDOQjAujPV39FZU97iI9zJsl9vSVpYFMCBpL3mJdXrMVz
         ET/A6NLS8DMiXU7jtJyVo6yL/TO/ex4w8Sb4LF1hKwQZmUrUQ63NToepfMRx87XXSA6v
         QIdJL22EcGjmeC+2DzVHQp9DAf0zefZePN2rf5p6bKRCy3VttuzS0bArqPeyuX0cMpN3
         2/PA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429880; x=1798034680;
        h=cc:to:message-id:content-transfer-encoding:content-type
         :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=rXK3n7cBicDDFyF4Iay0QVv23DBoczlp5i2tQLn2ceE=;
        b=GH0drDpYFZ/DrLgVuq3bdgCLgC3keC2LjNecEeh9QzIIucbTsc0v7ZrqkwFKif86BR
         cwPenQp+tijSfELiAf69Qt5E/aWYba31WGe14/K/XU3DtAfrgpzTMwFMtRGYjOn4jGFV
         3yx47bD1RYA/MLiMXJVXN7F8IxfNz/yV2/DHZDaEtDRJmB7rHt07JdLF71ZFpRiFqAvl
         5SDqcyVmZU20ekRdPaCSdpMXG7abion24o0YW+Ow6LItrpUlUohgKteClJ82D+Hz5U9f
         gTzG4kT2uS6sw5ijRMJh55XAvtG21AqvEOc1dnfmzuTCkB9nZ0S0oXWW/6exAxdYssWt
         TWmA==
X-Forwarded-Encrypted: i=1; AL+hErFA1z6spQzfTK/Xr4HVlOoDfuQwwTC5kc6CVZEr3mTzn+GQ6S++vy2zvG0ot4yuIzTTaddvGu/HaRTE@vger.kernel.org
X-Gm-Message-State: AB4q+uGDxQdBWj2PpJtOUe2UTvk6rEh/V3+Nzfq2br4KpwXEU5hctBG6
	RQYCRzWxX7lQt0qKhriNZLTGtsArUUg7x0aQlpwBRHQQnC7e8vt5ke6jy7Q2tYEqbvAwfj9haGn
	YRuz2T/s1nQY98UKWuBRmR44K6BybkXirNmkCYdZeqH4+TaqGzZyRz9rW7G2zOISg
X-Gm-Gg: AZFdTZf/KM0zqh6lvaXneRr83SZDjaPg3Ted9oVcRawEA9t6nROLwpp+6RyIz3YjNHj
	XFXRzdHispkY/cSdIofVpjoZULAWd5T6xWKxLNa+U/xfGvAunokCV7ZNwfU0bUVWh+epULZTtwS
	ggo+cVcwfE8nSABjCjixKhWAWmrQ/95x+94D2qdARSfufhPHEEw4JF2jz47sQCC0bWPQJN4WZxu
	Kmp1S2fmnDqOevvrLXN+tzMXahH07MNs1ELzJ86erZdTIXUV2zphKNqRofAHmbQkE2C6lKFoRmC
	wYk0iXRhIQZW1iEOfLnfProKUddz8YEKdzjjVQASZfsFLwpgvuwaLZdLKtUofeXR7iGb8zG7har
	6L/hdVNh/J+dunnGCKOJu+UrFyq6AyFncp/kQ6nv6ZB872ovNRuSL6PdVTFgeHnTAvdy00Ib/Ur
	S9wPXwtRqNy6iYzp2ISrMpZc9leA9WrmpyuhaBLyVOe8pqMjkF5wQDVPMliPQRVKjYlpRbZXq7I
	w==
X-Received: by 2002:a05:6122:152:b0:5f0:355a:37c4 with SMTP id 71dfb90a1353d-5f1b852f5c6mr34951e0c.14.1797429880552;
        Wed, 16 Dec 2026 06:04:40 -0800 (PST)
X-Received: by 2002:a05:6122:152:b0:5f0:355a:37c4 with SMTP id 71dfb90a1353d-5f1b852f5c6mr34881e0c.14.1797429879733;
        Wed, 16 Dec 2026 06:04:39 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c7f2715sm6036087f8f.49.2026.12.16.06.04.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:04:38 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 15:04:36 +0100
Subject: [PATCH] arm64: dts: qcom: nord: describe the PDP SCMI shmem as
 mmio-sram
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
Message-Id: <20261216-nord-pdp-sram-v1-1-226a9bf15e1a@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAHSaImsC/x3MMQqAMAxA0atIZgO2SrFeRRzURM1gLSmIIL27x
 fEN/7+QWIUTDNULyrckuUKBqStYjznsjELFYBvrjDUOw6WEkSImnU+knox37bJ1jYfSROVNnv8
 3Tjl/daYyiF8AAAA=
X-Change-ID: 20261216-nord-pdp-sram-d8d1963bf409
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        sashiko-bot@kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=2405;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=yYFftKypROvqa8bHujYb+OByV/UfcAX44MaDqeR//eY=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIpp1DFSjUful7YA7ly/gW2Lx8OGtMV7EEHoir
 D/oRTtcgbuJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayKadQAKCRAFnS7L/zaE
 w5rgD/4nbRSiHt0nTvEjwj0MtCi0t2hOirQVCFZtG2hdpsE2fZWRWywNpo4Hwv8cP6xlVC1RQzX
 3Q3kj8jkYHHgx2vcgKW4GJCialZ3m88hp6SGOSaZogQ+zMldWoa/B0Gf8KAXmPHSb8WgZXmZSWl
 HDyVvAg3tRtKGTt1nC2ztj04KvV8RhmlGCS7i0PsQdsiezQ7j9c8LUr8M5ucj8BBPPRnTJMsSYl
 j22sbVgW2nx9iPlAxSuUKGgEHwy+f+VECPTGwmPqt1COh2sFYKoU/E+PMKf0rafgR4qbVZZ72dz
 wm0ByGt6zKwb9uyXb4i+/yfJSzdV7roAZHqXAyaAc8lLjDah7k7g0IM49MUv4kfLLC/LjgM5BHk
 hMCJgBaFmwFPLsduTkR7sjbd+MLhHQCx6WLXCQiSms5/ng0Vp5FvYM3oZt3BURohcRfDPWZX7D+
 3pxqdPA0qpKEd1C9ypq8LZ2WMtmuyBUV5boC0M+S2G12ASU6WutUz7kTz1ATSqF0cTWIAjhxJql
 7aFgdwJw3W474i3jwN6OICRBU8ySTTdAILMuFmQib0Qbf4/rlAttQi2BtuzZ5EakFsRVw4MqwlO
 Be5N36f/8RSthOT4WD9CfVhwJT73y0TMydyPjNymkT8QhX6e4Ms0jJpracv/EhQE3HPpp7e23D4
 GPTxXEkeWEi96VA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-GUID: HDtvc0GNBDA41EyUBnWzjH6xAmK1ZoRX
X-Authority-Analysis: v=2.4 cv=Y+1tIReN c=1 sm=1 tr=0 ts=6b229a79 cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=0WzeX1U-0Q_TL2LcBdMA:9 a=QEXdDO2ut3YA:10
 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-ORIG-GUID: HDtvc0GNBDA41EyUBnWzjH6xAmK1ZoRX
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX5Z/BMHBo9Xdg
 Lmv7kZmoNzVoWt2RY5DxO1FB0Fcd5mura1VH7JS03ev3FeY7Ldj7198Xhl4W6mLjMX5u8fFmBiL
 WiD21XkMf8t8uppnRoY61ee485NPeUs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA1NSBTYWx0ZWRfX4GQikufr/PSO
 5uU/LfUmaDTrufupAU9bKyc8MkawmVjmrWD8FuFHIdG5ul22NNhr5Jr9M4zLUlaUiAszjiSMt/z
 vgKYd6Doj61hEIz2rW8z/UJqy98mumQTYagn6xSfZTzYKdtXZH4ahZvg9cbhnWRi76IsgtCDi6b
 aTDhb8renGie5EhdPU4MaAxSu1WAAWK2IkjhPq5nMHbv3pyKbHv37v/A24+v+LL0Ie7IhxBufJL
 7en1/EEvd2QztzPpWIUjzbpyQYXznIyZYAmItrsWBUj+PfHIY4a2I4U5BNQUep9dPC2imFR9/Eq
 /lpZRtRSgfvmT3WX4MsMR40eK1w3k8pYv687eAobA5Uy8k+7B6sJiHoHa+DtY+s7qV0tI6QNXSw
 M4/b1+SzZRIwUlu3MZ/GO96RstlJSpxW1sGVqjYQ44phvJkvfRev1NvplxBStKsuuS81DrvOTHY
 53bynnWZvx7TA54yKkA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 suspectscore=0 adultscore=0 priorityscore=1501 phishscore=0
 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160055

The kernel only reserves the range from the first entry of the reg
property in a reserved memory node, so the second part of the PDP region
ends up as System RAM.

The 0x80 byte shmem nodes also leave sub-page holes in the 0x87608000
page that memblock still considers free while the linear map rounds them
away.

Reserve the whole PDP region as a single no-map node and describe the
SCMI shared memory channels as sections of an mmio-sram node.

Reported-by: sashiko-bot@kernel.org
Closes: https://lore.kernel.org/all/sashiko-outbox-268742@kernel.org/
Fixes: 5e97460df08d ("arm64: dts: qcom: Add device tree for Nord SoC series")
Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/nord.dtsi | 34 ++++++++++++++++++++--------------
 1 file changed, 20 insertions(+), 14 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/nord.dtsi b/arch/arm64/boot/dts/qcom/nord.dtsi
index ed6ef7bdc4961..7d72bf3688f65 100644
--- a/arch/arm64/boot/dts/qcom/nord.dtsi
+++ b/arch/arm64/boot/dts/qcom/nord.dtsi
@@ -669,20 +669,7 @@ resource_scheduler_mem: resource-scheduler-region@8759d000 {
 		};
 
 		pdp_ns_mem: pdp-ns-mem-region@87600000 {
-			reg = <0x0 0x87600000 0x0 0x8000>,
-			      <0x0 0x87609000 0x0 0x1f7000>;
-			no-map;
-		};
-
-		pdp0_p2a: scmi-shmem@87608000 {
-			compatible = "arm,scmi-shmem";
-			reg = <0x0 0x87608000 0x0 0x80>;
-			no-map;
-		};
-
-		pdp0_a2p: scmi-shmem@87608180 {
-			compatible = "arm,scmi-shmem";
-			reg = <0x0 0x87608180 0x0 0x80>;
+			reg = <0x0 0x87600000 0x0 0x200000>;
 			no-map;
 		};
 
@@ -3725,6 +3712,25 @@ llcc: system-cache-controller@21800000 {
 				    "llcc_broadcast_base",
 				    "llcc_broadcast_and_base";
 		};
+
+		sram@87608000 {
+			compatible = "mmio-sram";
+			reg = <0x0 0x87608000 0x0 0x200>;
+			ranges = <0x0 0x0 0x87608000 0x200>;
+
+			#address-cells = <1>;
+			#size-cells = <1>;
+
+			pdp0_p2a: scmi-sram-section@0 {
+				compatible = "arm,scmi-shmem";
+				reg = <0x0 0x80>;
+			};
+
+			pdp0_a2p: scmi-sram-section@180 {
+				compatible = "arm,scmi-shmem";
+				reg = <0x180 0x80>;
+			};
+		};
 	};
 
 	arch_timer: timer {

---
base-commit: 25e3826fd0e2526f64bf8b664a2da5ea970c2ef0
change-id: 20261216-nord-pdp-sram-d8d1963bf409

Best regards,
--  
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

