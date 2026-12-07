Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796666572;
	b=D8Y15592I+Rgl2mSUctWj4oZvd7Vd/vcMJm2P76Kl8MovTCdZfB02UMA0h6U/FMNXoFz
	 xhzbkTXySijW05zlkeIQo1ffAQ65Hv+AIt0fLoAntMYubgUsPZfs5yHZX2Pia4PEyyYyi
	 RPCjqk5v9zBxCjqiQasc8kzIqeeQFGyfQZqbDO2KTbfjSqavUli/QMQBu4iSEyA21vmyu
	 17gYWKB4etGfRzRHxD12mYVgA+LJrLGXOjxxcXC1Gs8g67Snl0U7HUEu4Bo5q7XMGiogM
	 I4wsgL3QKjgodSfPcU+hv0SsVx2YSlnZZI+TJ6WMSMDZSE9wvOhgjyZHkW1b9EwxyNQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796666572;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=Kb5hpyO/BPkXwNZWQVqxug0JLhbtIW6bxBb2G8QZUXw=;
	b=S9PdOnmW/Z7iDlP+gxYhrn50kqTzSb2Tzu1tZgncuXbpdi77ab45098K/MuM+8X6rmp9
	 /krNvwI3DKkUAke6gcyEocPz0eqWg6w50KdpK4G0DVSCKmMmmaiMcIqjLVM5nL2tXkSSo
	 x8IXAZxnm7zc4gh33xw6SC5Pen7T10SC1bbitreFXhHsp7uPtLvcDroHrhi7+VOhTtX5Y
	 oFDJOSYljQ0pQME7ZQILv3+dhyTctQWDhbpliH7qdQ2vf2rjzyWX5fR/TDCkxrLkEhm3t
	 YOZ6dBnJVzFMHhiRYrbkvD83kR5Wk2YdHF+wzAgbOBaA1gTCv7hhCy9L85KUtOkkzMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MpAA+BKy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TFe014wQ;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D117606A696
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 18:02:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D117606A696
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MpAA+BKy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TFe014wQ
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7GVMJx3694638
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 18:02:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Kb5hpyO/BPkXwNZWQVqxug0JLhbtIW6bxBb2G8QZUXw=; b=MpAA+BKypyO20kPr
	sKHIj2zGLebfNRLFrsJHyc6LxvbUrt5Tm8c0hRkv3q5V8cdq8eJ1yzkUfFeNk+R5
	US//8DTq5r7r2AQHSqYyuj63StlBx0i7e4HHbU84uhUDTNe67GF0cGex5VPFYfKM
	yBauWtnbnWqOBiSSto5iPk8w1wAvduItWQN7/89QYNx2oiLlkSb1ktvlBmWjfh1t
	B7zuswGy2vr0dPUah2f4lNHCo8qCF2aj0Dod2V7ROg5E62HnT7PRL+TLa/NngU3A
	MaFvIyS3nPqp+Znhq8bwAIwSYUvTL03GzHprEHdU7qO2n0I7AIcDzGMGBCxMlfm5
	IVJcqA==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtaua6fk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 18:02:49 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b40b011aa4so5176730a91.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 10:02:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796666569; x=1797271369; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Kb5hpyO/BPkXwNZWQVqxug0JLhbtIW6bxBb2G8QZUXw=;
        b=TFe014wQx30LNouzKa7px05vrwZxHkZk4hLgv2FYlfiWzGnWR1+pRrqt6hlCVgOgjc
         KeO42ks/fkEB+X3Jwnku9eC5xBhYQu2YHvCMnuldZtorVy1PqKAp1hozrqPZOenK6MR5
         eMyY1P5x9eYf6MosycH/Zzg0bBmKaq2ZlntVDlU0+WWsCyXJCWAxexrHcSht7eGKwkVz
         o+U9j44HZVtdENcIoUd9h+6UenXLy+Av++RrSZhCrAGygUqzzwUCXUUtC/8/rb59ANoM
         Ltlt4Zqnd04XXFUUvW47v/4oe9UbS1op43dnYaaMLA7W5jUxFkTUCAt9dA62N6WO00Uw
         NpFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796666569; x=1797271369;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Kb5hpyO/BPkXwNZWQVqxug0JLhbtIW6bxBb2G8QZUXw=;
        b=Hpjr96xRizApw7muYPk+QCdRjQcYNexcvgPRbsQbejqGSovADbxJc/iFRyyGZiLxj1
         oOCq6UatCL0iqaq4nYYfiTt7x+ITN3dNn6StvqP/z27PEBQHOLjL4kQz83fsOg+GW2MI
         4pYi7Rty2wx7mWjx3Js4H+eZQAgIjiUQ7AcLuY9mX2893fnX01X+ahPNPGvg9AKhfgKt
         p9r9BPzrTjLCq05OubAw5zFIaMCkclCdkL4caJpbo+SLjYsbwvUGoHdj7n9PjCVnYbfV
         1CXMOFBdsXpqyiSiLPDcke2BXkFN+kr0nC2hPhM4vIcU4m5FiQDUsONWvB/ULpGKbFw1
         bF+w==
X-Forwarded-Encrypted: i=1; AL+hErEsug0eviSJy/TJIgnYTZKX+FCQF8c5a3breoN1EfJ8Ydma9zjoNMPQJbdf+KQcehq/t4FMAyuwPQQj@vger.kernel.org
X-Gm-Message-State: AB4q+uGW0g2QsS+Gn0GlyYaE+mhwnqBAjNu0IykX329ZjiCqwbKAKx97
	vA0ho4XyfOiP7LQPWgDcbvm8O+NAmpRix1d8Llv95WvhFP1ZieZA/ejaZg0JpKKNOMtQUxlV30G
	mqTLcbxLqOwlRHhnmRSbcRl00xqInDtNCy8V3TcoJfmEJU4HhMpwtXWEZvTl8mLxL
X-Gm-Gg: AZFdTZcX6LMtrFW8BWSrQLdO8UfAAH9OkEEKmkgphd7tiS8QhE+7vkDKVotzk5KLYDG
	NOKeCMdz2Ls4aEERNqPmljsNWXhBik13a4IF88Qfn4OmkRbvsBuaZAHISMihncOC4kXlU+D04yd
	GuVG16CkMOL4EkMj2HTd6toh70jxmcpFpC6Q8S+wQH8hjuWOshHwvzFdbfA8v5viqx6e5CAXxb6
	QFPHw93GrERRobLur1WI8y/S6Un4t2oHm00Pnb7BHZvAhNrzhV3MAQPkzVqT4i6uSTiJWsoRce0
	KLCxe79zuRFM28tPxsyEeKwk7X6kU4W4gfgIztVMXLYW0smfBxOxnrW6Elk7nT1YpV/BR4arheE
	gbnSYeipIF/N+zzA38hixHyvhXGP+beGF2+hrtNSx5YWRAMH21Eyql1+pgOxbjimLa0Wm5E9Pun
	rRYx/SlZ+iMg==
X-Received: by 2002:a17:90b:580b:b0:3ac:95d7:2fa5 with SMTP id 98e67ed59e1d1-3b5e0695f7emr10682050a91.44.1796666568877;
        Mon, 07 Dec 2026 10:02:48 -0800 (PST)
X-Received: by 2002:a17:90b:580b:b0:3ac:95d7:2fa5 with SMTP id 98e67ed59e1d1-3b5e0695f7emr10682015a91.44.1796666568364;
        Mon, 07 Dec 2026 10:02:48 -0800 (PST)
Received: from hu-mohs-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd40701sm314690a91.11.2026.12.07.10.02.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 10:02:47 -0800 (PST)
From: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
Date: Mon, 07 Dec 2026 23:31:45 +0530
Subject: [PATCH v9 7/9] ASoC: dt-bindings: qcom: Add Maili LPASS macro
 codecs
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
Message-Id: <20261207-add_shikra_support-v9-7-0de030b0b6d0@oss.qualcomm.com>
References: <20261207-add_shikra_support-v9-0-0de030b0b6d0@oss.qualcomm.com>
In-Reply-To: <20261207-add_shikra_support-v9-0-0de030b0b6d0@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>, Krzysztof Kozlowski <krzk@kernel.org>
Cc: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>,
        linux-sound@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>,
        Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>,
        Ravi Hothi <ravi.hothi@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796666524; l=3075;
 i=mohammad.rafi.shaik@oss.qualcomm.com; s=20260424;
 h=from:subject:message-id; bh=cBaR7V5ASJqHizccNRAHhu412fX3BksgkBmnut+5zdI=;
 b=zGqmWGDdrOmeS3xwVDWjJMsaVqlTm/XL88G2IE/QnyTN5g8c8Zfii02NI5gtukrLyNHnzl8s9
 Fv3OXAlCdAtDO7KphkbPgvOZqqqH+09XWXMmUwoQ5FUcYlqRxaAuIgw
X-Developer-Key: i=mohammad.rafi.shaik@oss.qualcomm.com; a=ed25519;
 pk=KZedmYgMGYOzuTpLGv56tdrL+pTLDP8pdmfQ91xemiA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfXyuqiFTrXbBSB
 mCSkhQYuZlkXGcO7ia1a2f4EhO1I7iVIuVseAX0lggct/l3Fxrx/jA8sMqkP0MXNhAp1qgXZyYx
 sHtDtZbwQQsSavYUpledKFdhqggB2qw=
X-Proofpoint-ORIG-GUID: fQdREqS0kbpKSREPGVbl1_6WU5fYZkhG
X-Proofpoint-GUID: fQdREqS0kbpKSREPGVbl1_6WU5fYZkhG
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16f4c9 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=ZHC3FEcZ_ob5qnZy4yQA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA2MSBTYWx0ZWRfXxnsXfCGRWqri
 Fjh4xpqhITCOZZcxHB0yU+xFhLWLHL75GYiiMTrgO7fC5UmhgSdYMKtl7KfZaFvPRnuRKaKTKhs
 IB2tW1k0gZBGj5U09DorMRm9pSm3v/BADT9X1u3YTyuqSWEI/cX2lx73C6Gguk4NDd8h0mAGdpG
 S9iv/O3aZwzEWgjbzPlqt1oPlqKE3z/vpbtRMULFd9Gxq8cUbI5ZZLv8AIhnf/WUVtI7//1uAEP
 Nx50iaeejjXU0/M0cUEySnOUvV9JjX+dqEsD3Ev1JlHLeksFT380OGAn41DDNyDY3Kx3PO4dHwV
 taJjStGcfA4oH2ffzpEoPL0rIljVtQbGovTrprQR95RplIEu+L43fekPj2PJZKwmefcoo+0A75/
 if+rAenU88BlmI4v2AODf3haAcF1zDEWekdfaBNH6DheYcoSt5eqywL1b+ZVJSFk0fbKXincg4j
 2ewoe1BFmFs1TSZSuDA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070061

From: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>

Add compatibles for the RX, TX and VA macro codecs found in the Low
Power Audio SubSystem (LPASS) of the Qualcomm Maili SoC.

The Maili RX, TX and VA macros are identical to their Hawi counterparts,
so document them with the corresponding Hawi compatible as fallback.

Signed-off-by: Prasad Kumpatla <prasad.kumpatla@oss.qualcomm.com>
Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Reviewed-by: Ajay Kumar Nandam <ajay.nandam@oss.qualcomm.com>
Reviewed-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Mohammad Rafi Shaik <mohammad.rafi.shaik@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml | 4 ++++
 Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml | 4 ++++
 Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml | 4 ++++
 3 files changed, 12 insertions(+)

diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
index 17fa54799d7b..44e3cde055d8 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-rx-macro.yaml
@@ -21,6 +21,10 @@ properties:
           - qcom,sm8450-lpass-rx-macro
           - qcom,sm8550-lpass-rx-macro
           - qcom,sc8280xp-lpass-rx-macro
+      - items:
+          - enum:
+              - qcom,maili-lpass-rx-macro
+          - const: qcom,hawi-lpass-rx-macro
       - items:
           - const: qcom,sm8350-lpass-rx-macro
           - const: qcom,sm8250-lpass-rx-macro
diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
index 77323fc2227e..666741e5869e 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-tx-macro.yaml
@@ -20,6 +20,10 @@ properties:
           - qcom,sm8450-lpass-tx-macro
           - qcom,sm8550-lpass-tx-macro
           - qcom,sc8280xp-lpass-tx-macro
+      - items:
+          - enum:
+              - qcom,maili-lpass-tx-macro
+          - const: qcom,hawi-lpass-tx-macro
       - items:
           - const: qcom,sm8350-lpass-tx-macro
           - const: qcom,sm8450-lpass-tx-macro
diff --git a/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml b/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
index 373b1a0c9066..40c6f16db008 100644
--- a/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,lpass-va-macro.yaml
@@ -21,6 +21,10 @@ properties:
           - qcom,sm8450-lpass-va-macro
           - qcom,sm8550-lpass-va-macro
           - qcom,sc8280xp-lpass-va-macro
+      - items:
+          - enum:
+              - qcom,maili-lpass-va-macro
+          - const: qcom,hawi-lpass-va-macro
       - items:
           - const: qcom,sm8350-lpass-va-macro
           - const: qcom,sc7280-lpass-va-macro

-- 
2.34.1

