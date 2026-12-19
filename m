Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678796;
	b=l8pChL6jN5VR9LBflgZ0eZeGp7mCPaCsZrJQBxMVJM5Dl1WtdrYZP2Ns9uPV31NpL9rm
	 nfEN6ESbXq/1XmACt96Aav9oP6rZCE/Alu87uZxX6nj/j4rt2JTlYX0lIdM9sVu0fQaBF
	 kjWaXbA050ZNvisqVr+KH1Vd21sG/yNS/aNuaADr/ptO+1B10CuTRO3XgaihtodMi+Ywg
	 zqnZFKaYg07UsHx7VapIsyXgcLlsKR8S+EK8rlATmzjAgjtJRjIZPbgv5fmnXo1dpJqdM
	 V0znqrBxEUsZlGguoo2dPbr0l4KtagGhiNJ+P5L9kZ8/IQWow8HHXGJE8/YwngQKiMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678796;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=;
	b=3m57Ul/mFYzOXSq+rKfE41yIqr+N1ovCWi9vcd4a5HrxRaPIETuQKkY6G1QqEjTim4SM
	 ngWYSN89qkxyOMrs526MiIcY9KVejbrgLh1MzsTmnmcWLVwpxjBLq++pbOuR305FtmFMp
	 OeDPa2sbLKD2lUqqBKQ213SQtTs4NbQKetbXSRFX70nOMRGS3r2rHXvZSPhC0W8ZbrGL9
	 6gc/5t8iGyNiyqrISOwVoTec5JJNIjPlGSkhWXV5zmZDycphu0uWkJlegjFYqN7YU1P9L
	 ZVUaB8hJzaCdShomEh56NSDLgNEqXMBMXy9DvqaMU3ZVI1FNRCY1qRk3FH3xWO++wjg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YVM3Ely0;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hmW+1tZC;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7E99606A683
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:13:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7E99606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YVM3Ely0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hmW+1tZC
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6tvpW771841
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:13:15 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=; b=YVM3Ely0eyWpt+kJ
	U7Fhl+VVq4V6Ea9TduVd6zQGAPazvTzBKxreNQFD+Y4kPFHRhOBi0yk7co3wz4DY
	MyKzh25tr17wmU7aOOQndZl4lasZ99fB0vjA4Jw7Ze1YHjpwd6rqFWm6HMAYqmjg
	zFG7Z0LA7xhbIgBfydxq53DAdN0ZfUzpp0QyZB6YdChxJtm+l7Y2Rxh7QY7IGju0
	883P00zbQyFHLfO3FRSC0/57ZlqMjai5FYN4TSqHjfuB61bZjtkIIiSnB8vEtssN
	qs32Hfg3sUUoF5Vq9WqF3vgGGhPhdL/WWr5tNmami/M2H4S2JlmPeAyFm89a7w+o
	xXaRLw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnfmes4w1-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:13:15 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-94cf0da7f56so683958585a.0
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 03:13:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678794; x=1798283594; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=;
        b=hmW+1tZC56YOO2K2Fvy/f9k1vD4w0pQzDNtmlEe1pBTGDSv8vwRXTp9CN9DCWUbwID
         uHNsgp3ABAkUTolKXFkLDp9DiDzTOHXYNjW4+QV/ism+pWzRE412ybyQpCKlmcCUP8nl
         zE0mb2ieaBPSkzbiwIOAF48sTtKdzwVOjFxfsKvZJLR0ZSpLzjF5K5r27M8WPVrlcFzK
         G/Fp3r4OO9YbdTDL16ET1i+cBy7Xr4eSdIBtMhxiZZqogLUsLA2Z38T9UUGVSTcibHJ5
         sczf1Qf8AmTUF9g0wgfuARj7H+AqK+A5l8hUBsDi/Rnk5NwW3u7D4nwqGcfnkcj98qWq
         WxjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678794; x=1798283594;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=i/sHknYxxXnjjy9MhhbD9ScgbTSDqH9c58l1yUFHZf4=;
        b=0F6gPS3wL0xf2ws+FQ6OqGea4BFrIjyIZjXnCDSqe3FYAJvuWJhBWF0vwORqC9zdyI
         dRDJKo//LH6gyJeZCYes0XKo+ZJspijZ5T4UNGfUjv6DQlly3gSTpID6bve2X8b9vOBY
         Udhx6+FxyrAGEsKkBpDQv8YYBU2PhNh4WXr6EJ2GM5JYeUYH1bAH5oiXhHXG8ZHHfm/v
         3FrM5oVkvE0HA668Bvb1P/XtAeXSkM+uEeOETwHwPb4mNAs7Dd1h5/bT1kFWsqsCf5lP
         c2BWLmMDL0bSN8oiKEyt8UQkJ5ol/nQpPWMD3fMPKelDHvSBFPdh4jpNhROcIqDqjq/p
         qjgA==
X-Forwarded-Encrypted: i=1; AL+hErG4halLQ3c0kIf6uYv33bvx70fAXMCFoBW+QFd56EtKGkwQy37C/ZrRa5zo/8Wk9Tj1eRcvBSHwV4aN@vger.kernel.org
X-Gm-Message-State: AB4q+uGjW2bcGJy7eKScxpoel90y1+ZK6h4EK2PxzvSlkK0o+S1eNrg8
	sKNW+VvGZ9k8VgBBTROrtMgLAyikbuFmH/xhh2+JMkqBOBD1RZW5GRi6e5Ni3qw9TTSvStbgwC/
	ZbzkahhG957LmmAQ5oPbLvQBaFFcq36U34bF2aHyhRhRAt4I1n4obICCz00TvgSEm
X-Gm-Gg: AZFdTZcyC7zJxluBFJca4/k8n7iz9r+n6ej4dP+s5ic5IfnSsrp6Gq7HI5LjDjKqh7y
	C9MtknhH1rP1q7PJoP5jMrVcFGi1OIUvNqyUf0kus+e8NbbdhjdBXfzRUMkO9TAf9zLU1/zjo3l
	g5sOTNuakeb3q6ZJtFeQ6ERLO2sFi2n1qMVcL3C3jGBLGGtWn3/vJUBgdVl6D4zZBrFA4Inz70k
	FrVjdaCNd+0jZH8WJkrGUnrqFH7YMooN8jb8z+ay6QQ1EF8pEvts429LNiBwPwyehuDKxeptfwq
	G+BaGI6U+qIHalgR/BjOgsBPAHNQyrZRquq1S++08bcwHeHDpmSNvPTFTx4lqnYZj1LiYZMRpuz
	R9AGDPXw2BlIRlEVQqvpqoV0TRrPnSPMzkzVL8tT3gzkyqe1wlQlzZbLxmSp4zJLrcJpXBfMLfN
	LRlUUWWhm949TxRQE8uYo3kJomc1XsuwauSVV3QFymCqNbjv2cjlyK07Bn+rv7tH++fv8f6/Xj
X-Received: by 2002:a05:620a:410f:b0:950:a0b:878e with SMTP id af79cd13be357-951da0ba350mr229416485a.11.1797678794006;
        Sat, 19 Dec 2026 03:13:14 -0800 (PST)
X-Received: by 2002:a05:620a:410f:b0:950:a0b:878e with SMTP id af79cd13be357-951da0ba350mr229412385a.11.1797678793466;
        Sat, 19 Dec 2026 03:13:13 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27d11bsm4625791fa.20.2026.12.19.03.13.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:13:10 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:12:59 +0200
Subject: [PATCH v4 3/6] arm64: dts: qcom: pm8150l: add LCDB regulators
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
Message-Id: <20261219-sm8150-display-card-v4-3-693ea967f968@oss.qualcomm.com>
References: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
In-Reply-To: <20261219-sm8150-display-card-v4-0-693ea967f968@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
        Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
        Kiran Gunda <quic_kgunda@quicinc.com>,
        Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
        linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1022;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=vFZdnIVDELGQorrLXqxIgOkdgfdot0pm1EFYHmCBaeo=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJma6gW5NBu1KMH4Ck2im4QexwzC77D/OLMzoj
 GkNfUxYP/eJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZmugAKCRCLPIo+Aiko
 1bjnCACLK4nYebqzLGvUTJrfDxstNFvUGpC7lBv6FiCOLaSEO7zO6nNkg7wxJLZKFxLCeCF6NU7
 72OmuRZ/bnCiocCO59GGwD6cK4Ivz8cqS8Cq5Q1mRuu27GmINbec5tklZmR8w4p4PnAm/FEAEvf
 6QQ5ajqa8iEIFggoOKh3wIz6788XQRgjuzGzHqamkc4vcEbiVOI4OJgoa7QJcoJtNwV4u7nsd8O
 /N3LwoTeBsdvbknkF77awWoLjqf6HFIqj8TeHJRN2+AvlKjOe6GTeXf//QuS1Z1oI1s/32vocdd
 EmW2hc1zzkjQ9OcB5V9ZJuYJ1y+JM1qT1SUAE7f2juAlzAWQ
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: 4KXEb6w3W_2hl59mYCX3qKdT-01FEVXe
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX2K4sN7GtFA3l
 BHz7FngUTPe4peJyvVf+Kcvjo86UECj3od+RnNGq18r6BeDd+PYwVH+rQnq3xd7dgIWNsraRwxF
 V3cLVzMQnviLm1OJnGuzK4cadp8YhigP8d1ExV2wuB4a020quWH7E2ThdSve754YCWW1ZEBgxgN
 GTZvxflSH6CTpOxO+cUTQX2T0UqUcuV82CJt+H1y1fKTqhXPVUO+0t0bUjfsYUX0jybXft/+lk0
 nQAR/iAFOT9WiER+ZX4gM8/AkNegOjEDeDyUjx/QagKpkYTX8rc1k2Z/HNuGA+3Qj511BxNYSI+
 i25x9KuI/qNSJ0w0sIh83hkesk2CgDWfV7EZGea3kMgrhM4zOL/53yQQOngRteZDBXHwr1Jcf05
 5DZ2+nSPVO2EZP+VqCwFayaSVf9bQjkIzSnbGY/sid6s8gDDr3YN6Ddpln39ZxjcPCMr6kmHohC
 hf1nEEHzVRVEZbZwsLA==
X-Authority-Analysis: v=2.4 cv=V9noQuni c=1 sm=1 tr=0 ts=6b2666cb cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=EUspDBNiAAAA:8
 a=iSqtJsaWCaQ-tE2kz_kA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: 4KXEb6w3W_2hl59mYCX3qKdT-01FEVXe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX/WVsQioaj69x
 hy7DywRES/bHASrShwplkhQqSIoNiuzBuyGaCP0yZ5geZFHh0DpdpmR1JCcAhpLRcIXV7IL5ZPA
 j4AQUIyEEud7zY5Evxs2jjexALtUa/g=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 impostorscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

Describe the LCDB block providing the LCD bias rails. Leave empty
regulator nodes, forcing board files to provide correct voltage.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/pm8150l.dtsi | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/arch/arm64/boot/dts/qcom/pm8150l.dtsi b/arch/arm64/boot/dts/qcom/pm8150l.dtsi
index 3911d6d0d2e2..8d2136d165b1 100644
--- a/arch/arm64/boot/dts/qcom/pm8150l.dtsi
+++ b/arch/arm64/boot/dts/qcom/pm8150l.dtsi
@@ -141,5 +141,19 @@ pm8150l_wled: leds@d800 {
 
 			status = "disabled";
 		};
+
+		pm8150l_lcdb: regulator@ec00 {
+			compatible = "qcom,pm8150l-lcdb";
+			reg = <0xec00>;
+			interrupts = <0x5 0xec 0x1 IRQ_TYPE_EDGE_RISING>;
+
+			status = "disabled";
+
+			pm8150l_lcdb_ldo: ldo {
+			};
+
+			pm8150l_lcdb_ncp: ncp {
+			};
+		};
 	};
 };

-- 
2.47.3

