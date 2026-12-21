Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797861837;
	b=wRCWU8eRUNdAp2ipPclpvjLCNeRr1DrEX/wI6AqXOmpW9z26XycHXi6mo5zTVprO1Kv5
	 Y74zEbnEjW1ls8NatgaNM+VtxJ2359hT2JPJcEi1ZJHsz+deTaoWA6ou9W5InTzmtCzWp
	 IIQaOnScVi+zXQR1tM7S3+u2q6vFUUydqS3l2cyPrm+G29D5N6+bmmCu9f9dq9h8DzEN9
	 KlDc7BYK8zK47iy/bwhEItQgINzA+xdlUD6wkJbaa15fEhThxB3xAnEhSIGo9czFCU2SH
	 seGkpR69arqk0W94mMuxlsO+0kh05h12stpfrSd4gQKMfwT+U59BSib758qFygb8m+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797861837;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WOxFqRMz0sFYAZAO1kmfsAXJmGnXUOqR6pX5jjT7gsE=;
	b=ODU1+BAI1Lz1WPs+1JbxQ1CmWvZBDPlhBXPPdd+iXmnwIi1pkuPksERo6h4EFfeu+YYV
	 3cGuXZCV2K6IDVexyi/n0gwMAFkNF3HKmgOIaMf+f/pI/Am7ktSXjeSy0WNMDN6N/+jEe
	 BsZul/u5DR5eItiY2dWgwtHnS+lnGhAXFssLMmEOS8O/0Kh3Q99PH/5bw/S5yuLuQ8LET
	 9yqS0kOH8lrLFfivAiGXihmeT2h040ZWAIH/s6wIBzp9X6DxRRJSz0+605EdwGEq4Bni0
	 XDAv60FmngpI2YHitbDUnf/0ecrsQwmBLGPvYm14ZpQLM2UBH6gZSlx0e25RVzPDF1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="OP9/oPMt";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=egQOakV+;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45386606A6BA
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:03:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45386606A6BA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OP9/oPMt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=egQOakV+
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BLBVPAA2350057
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:03:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	WOxFqRMz0sFYAZAO1kmfsAXJmGnXUOqR6pX5jjT7gsE=; b=OP9/oPMtN2rdeO+1
	/wEU8ars7xC4xOlkh/0cKJkf7zEupGOhdzm8+r9N3cPUYmrX1vUnqu8IsBGd5XiP
	XdirZQbq5yQQWtJn5excDw0U0NqqBWezc0rEHo2Iud2XGvROMWR0oUwJMDJQqVaQ
	JljkjfJKlGneCAqWLZN5u/fcM9KmEj2QIEM/JEe2E0Fi1HMVbaQNXipLFjJetK1E
	gLubzlUIyi/94tCq4tGcyxJVkOcxMLqTXA3rkqf/oFCfebHONGeFkOaHNZp1dpde
	7ASupFp4ghlwPDyQxyU5TI/3fRY4j+/phMPgV2Hxlbvg8qXF2ENmM4c2aDblit2p
	dASN6g==
Received: from mail-vk1-f199.google.com (mail-vk1-f199.google.com [209.85.221.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpy1j9f1c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:03:56 +0000 (GMT)
Received: by mail-vk1-f199.google.com with SMTP id 71dfb90a1353d-5f1c8e5862aso906386e0c.3
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:03:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797861835; x=1798466635; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=WOxFqRMz0sFYAZAO1kmfsAXJmGnXUOqR6pX5jjT7gsE=;
        b=egQOakV+CDFzfI4ssBOZf9BXWUnZjAZe/Fy2R3pCouc0cMiN/IcekumhgTH/wn2HpY
         HamjKwQaK5LcBp/Qoe3COE9vNiW4F6bweCErTm4ipRugARnrJJpj1m/B2rVJhp1bcdHE
         PTWIk80s6Za0EgG2i/DR/KoO97mAI/9HrOBexbRX0ujnA8uuz4dS63ZbtGxAK6sJQ1Ml
         QY5VL4gAzZSuptcdr6J7WY4S4F2udES/OJpoe91BsSGp45WrEnCYIOaSkIcZA7eh8H8o
         Y6HZCvY5gZfsJlfLy+mhlxmrWe9etwBb9sgX5RqzZYeFVehqkFsq/kfuWMeF7YS1Z61B
         o4ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797861835; x=1798466635;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WOxFqRMz0sFYAZAO1kmfsAXJmGnXUOqR6pX5jjT7gsE=;
        b=ddzYuMnsI6oXxcAldu97F5iaDXn11Ylc1+g+NJkgMRqN6aTJ0gqAd5muqmqDhD05mS
         foyL2BrhJKpSNjJ3Ik9GOc/G6s/hnWeov+dnGOy306fyNv+k3AOwhR7MTFjKUKDyTXNf
         P7IbTNf6VM8nDZp+fiyUyHvGj3NBYvs6scltVt/yhmwRVE4c6tdFCCaKrPrWxtuUluHT
         1nB1xWxH04JgnBzzQMppv1Ja71AHYWN1qauhs2S2SkpfmrJqAWm3d6VLG1TNaE3Ii0LN
         AR+yR4658DkF2RBbiq8QpxhAfAzM7+Q2An5a5ZR0E0UkvR2WR/v7BDjwYLTP53VNKJBY
         w6kw==
X-Forwarded-Encrypted: i=1; AL+hErEYZP9ChNMkBg0j7ew1QUcBj9ovkI+iUGdzsW2XFEZep7U5N6GbEb4hZkx1q+o1lvUkat/D9O2UpX/H@vger.kernel.org
X-Gm-Message-State: AB4q+uHjjwGjpJP9P1Hl1JsM3hyH7WVDRRopNWh3sOrHWA/WdXYL7NjY
	qmn6zDxtr1rfYt+R8+SDt07KlH3rd0W3eDfVHopUNm1dsS5AdGcP+CI135shGnKk5XWPBiPfAWR
	ZBDK8QH7kYD7nRljAxT//7LFaj7lFQPcSiGFOIH3rAWsSaBEhgTGTcfSi107RnnTa
X-Gm-Gg: AZFdTZe6RAGUIJ8PpuQVuKDytk6drbwmoaMscU+z3knX7x1GCkMlSUBxU5xYGrk4ExH
	KN3cyUFyWO74EYQeMSXqTVrj4B20v10+0RI/e34A6ZeHsHZ42aynfbRT4KK8GrKW4qBw8yodcHA
	hSlov5aQ6GEDRBlLlOBejwsVx3WqaIncCj3OHtAs8arrT9IQ0Ug+SYl43iTtn05+JkgJQrqaJHW
	TO55DY8EN7oVMh9xp9vTqi9RG+ynV2zpihKeJMa8FEaKOKAF6F+xnnypZx6ps16TisxjQWvLzAt
	fdlOeEDqQvuz/VH+wA3QMP0pwE4dLo7DzLHbENKweWOWkHfx2HmrsoDtc2xP2goFP59o5LNgAxL
	N0f+cGd+5EnGfrsOCYac9cgMOEn3McIM4TMpVV2uxXv+KprtGLXTHtXOTFWT0ZcPYfbKj/kQjt3
	1PsJzRRw==
X-Received: by 2002:a05:6122:4f93:b0:5f0:4c5c:7608 with SMTP id 71dfb90a1353d-5f1d8988de0mr1923398e0c.21.1797861835393;
        Mon, 21 Dec 2026 06:03:55 -0800 (PST)
X-Received: by 2002:a05:6122:4f93:b0:5f0:4c5c:7608 with SMTP id 71dfb90a1353d-5f1d8988de0mr1923342e0c.21.1797861834773;
        Mon, 21 Dec 2026 06:03:54 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:de8f:de25:7769:b324])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6386e5sm174951466b.66.2026.12.21.06.03.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 06:03:51 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 15:03:33 +0100
Subject: [PATCH v3 8/9] arm64: dts: qcom: eliza: Add HDMI display with HDMI
 PHY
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
Message-Id: <20261221-drm-msm-hdmi-eliza-v3-8-cc003c7f5175@oss.qualcomm.com>
References: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
In-Reply-To: <20261221-drm-msm-hdmi-eliza-v3-0-cc003c7f5175@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Abhinav Kumar <abhinav.kumar@linux.dev>,
        Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
        Marijn Suijten <marijn.suijten@somainline.org>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
        devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        linux-phy@lists.infradead.org, linux-kernel@vger.kernel.org
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=3453;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=QV6c4D6ZtuGnH+LZXvdPu9W1NG936v5D0ssM8BgW4+Q=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKTHEOueXl61riOYv66+kVMyko2E1UXJKknROr
 GVVUinb1GOJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCaykxxAAKCRDBN2bmhouD
 17AbD/9ikTorHuWB2zLuaPr6uIwFWd6YkDQ02OVs9VaquFIqQFb10aLa7vvnRbYwN7GVvAGzinf
 P3b1Pit+uGPMQL8aJRukaKWM3aqK3e8xViaU47q4fIsh4vJmm08m8FRyQzUzBdclB1jQDikWoUk
 dZps0/UvLtbibGGAtqbqIemgAXey0slh+ZbcHitNTrVgMzYnWwQqprkIwJzqRmzTT8zHGJopLLY
 Lh14hPv3ocpEbPznTaCsT4zOkrVV1jvWMAhO9igu6HclB9Q23kRUc2JERzmooutB8nWIg9fSlAh
 YsgPFe3goUENSQRs4Q2riYTU6RQMCrUh7pw2Y4av4Agq0DXS3VOC36vf7FAGsiMZ/kZqI5TlVsf
 Yjsy5EjrkAYyJG8EH4Tzsf8nqvEyHg8uZw0qxaQJshfsKY3tZf2yCaDFjaqY3B91MehOtP2D7hU
 8Mg4wCHr8PW/JHHzoQ5MHcPQLqR2oxiS+Jd9eyo7mNoF2lTCqBzPXIwyfIwW0b4/Q8o5k30svLg
 /nGP5VVUU2LSiv4lVZ+Mv+zLDKmVGcYJbC8BHIKZDGD5umNjl1cCZ8V/j7oSBdDuIAZPsZpxFGH
 2UQU6GeCBqseVxZFpSKzFUEXQy0d/cICFVQ4iTz0Z2GTii+Ht2hQViH/fAp6fMXY+WNIub21yUU
 xuPylfCgV4wOV0g==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX3XdXu2/AsEvH
 5o2MzPdufYQju8TD9PqZQh/9fx6ndXebpPE/ULsPHMGT8fuTcKqjr/bxYycZ2QStZKsRj4gxhS3
 YGINK8TFmeF6cX9VD2wldnd3ZFJA1qY=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAzMyBTYWx0ZWRfX188A5ZZEg0nw
 DusWweFKVgMW4xpyeLzimtWVheuN+shMfuDZTKbUZCbY1+lAGasIBzn7pgkNvG2BR10dp9EYHUv
 xx+6IlKB7BIdxQb9goL2VRIKiR8qVuhUNSb9HGph32kGDJKcqLANL7UORZkHYRb6Uy3HbFA18ES
 bldHphdc7aD5QVNOs4yR4BRk8qWiSoG853xIxIH1a47xC5KVhFFDjMBbkgPkm9XSCovtQ4euTxE
 VHcQC4luEFfDr9w3mFJKM1iCjNUhLsEzmUmp1UQ7puh/3/a/1+uFhu2ttI0DBcL7ZYaFZyys80l
 bctN8c4xWP8y27z3UOR0LpeynJL9tBSigN5puAXCw4zDkWq+kQXbO5np/EdhuikaXXVS7G0Rf2q
 O+tigRK0jMms44lDNgWdLQnr/1nXp5YQb6bD9dhzKeaOKBBcwdIxMwNGShfzRzdJ4Cv/e8Q2mZi
 BD/pG/+GZlXzG5U90Mw==
X-Authority-Analysis: v=2.4 cv=Y95tIReN c=1 sm=1 tr=0 ts=6b2931cc cx=c_pps
 a=+D9SDfe9YZWTjADjLiQY5g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=BhlsTWrtbvULCAht3EwA:9 a=QEXdDO2ut3YA:10 a=vmgOmaN-Xu0dpDh8OwbV:22
X-Proofpoint-ORIG-GUID: iQY2WERxXEo1Z8lSCDx9TmgT46hX5HXK
X-Proofpoint-GUID: iQY2WERxXEo1Z8lSCDx9TmgT46hX5HXK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_04,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 spamscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 clxscore=1015 bulkscore=0 lowpriorityscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210033

Add device nodes for HDMI (similar to previous one in MSM8998) and HDMI
PHY (new Synopsys-based block).

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 arch/arm64/boot/dts/qcom/eliza.dtsi | 99 ++++++++++++++++++++++++++++++++++++-
 1 file changed, 97 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/eliza.dtsi b/arch/arm64/boot/dts/qcom/eliza.dtsi
index 4a125ef386c0..7e3687fb6a14 100644
--- a/arch/arm64/boot/dts/qcom/eliza.dtsi
+++ b/arch/arm64/boot/dts/qcom/eliza.dtsi
@@ -3051,7 +3051,14 @@ dpu_intf0_out: endpoint {
 							remote-endpoint = <&mdss_dp0_in>;
 						};
 					};
-					/* TODO: HDMI */
+
+					port@3 {
+						reg = <3>;
+
+						dpu_intf11_out: endpoint {
+							remote-endpoint = <&mdss_hdmi_in>;
+						};
+					};
 				};
 
 				mdp_opp_table: opp-table {
@@ -3286,6 +3293,94 @@ mdss_dsi1_phy: phy@ae97000 {
 				status = "disabled";
 			};
 
+			mdss_hdmi: hdmi@aea0000 {
+				compatible = "qcom,eliza-hdmi-tx";
+				reg = <0x0 0x0aea0000 0x0 0x1000>,
+				      <0x0 0x0aee0000 0x0 0x1000>;
+				reg-names = "core_physical",
+					    "hdcp_physical";
+
+				clocks = <&dispcc DISP_CC_MDSS_HDMI_AHBM_CLK>,
+					 <&dispcc DISP_CC_MDSS_HDMI_APP_CLK>,
+					 <&dispcc DISP_CC_MDSS_HDMI_PCLK_CLK>,
+					 <&dispcc DISP_CC_MDSS_HDMI_INTF_CLK>,
+					 <&mdss_hdmi_phy>,
+					 <&dispcc DISP_CC_MDSS_HDMI_PCLK_CLK_SRC>;
+				clock-names = "iface",
+					      "core",
+					      "extp",
+					      "phy_iface",
+					      "pll",
+					      "pixel_src";
+
+				interrupts-extended = <&mdss 8>;
+
+				operating-points-v2 = <&mdss_hdmi_opp_table>;
+
+				phys = <&mdss_hdmi_phy>;
+				power-domains = <&rpmhpd RPMHPD_CX>;
+				#sound-dai-cells = <1>;
+
+				status = "disabled";
+
+				mdss_hdmi_opp_table: opp-table {
+					compatible = "operating-points-v2";
+
+					opp-150000000 {
+						opp-hz = /bits/ 64 <150000000>;
+						required-opps = <&rpmhpd_opp_low_svs_d1>;
+					};
+
+					opp-300000000 {
+						opp-hz = /bits/ 64 <300000000>;
+						required-opps = <&rpmhpd_opp_svs>;
+					};
+
+					opp-600000000 {
+						opp-hz = /bits/ 64 <600000000>;
+						required-opps = <&rpmhpd_opp_nom>;
+					};
+				};
+
+				ports {
+					#address-cells = <1>;
+					#size-cells = <0>;
+
+					port@0 {
+						reg = <0>;
+
+						mdss_hdmi_in: endpoint {
+							remote-endpoint = <&dpu_intf11_out>;
+						};
+					};
+
+					port@1 {
+						reg = <1>;
+
+						mdss_hdmi_out: endpoint {
+						};
+					};
+				};
+			};
+
+			mdss_hdmi_phy: phy@aea1000 {
+				compatible = "qcom,eliza-hdmi-phy";
+				reg = <0x0 0x0aea1000 0x0 0x1000>;
+
+				clocks = <&dispcc DISP_CC_MDSS_AHB_CLK>,
+					 <&tcsr TCSR_HDMI_CLKREF_EN>,
+					 <&bi_tcxo_div2>;
+				clock-names = "iface",
+					      "ref",
+					      "xo";
+
+				#clock-cells = <0>;
+				#phy-cells = <0>;
+				power-domains = <&rpmhpd RPMHPD_CX>;
+
+				status = "disabled";
+			};
+
 			mdss_dp0: displayport-controller@af54000 {
 				compatible = "qcom,eliza-dp", "qcom,sm8650-dp";
 				reg = <0x0 0x0af54000 0x0 0x200>,
@@ -3486,7 +3581,7 @@ dispcc: clock-controller@af00000 {
 				 <0>,
 				 <0>, /* dp3 */
 				 <0>,
-				 <0>; /* HDMI phy */
+				 <&mdss_hdmi_phy>; /* HDMI phy */
 
 			power-domains = <&rpmhpd RPMHPD_MX>;
 			required-opps = <&rpmhpd_opp_low_svs>;

-- 
2.53.0

