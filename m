Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=54.204.34.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798626215;
	b=W4roPoOjork73Y0CcS5uZgcz9ObChCPk/Yis4iCkqFImue9+pMqfqK3mYiNFRghUCZ//
	 kVAiNoTHkXOLeEemL4cJm7gkNrgTyGZ82WtnwH5xtBNTYgT8KwnM4FkRPQH/fdlH1lrIv
	 0474eTfGohbTqC7zUElxhiOwApsLhTF4tiV/xbM90VIVPz6HTtL+LzhtWt0cSR3aibadw
	 PJSaWOU1K/L6GGoecP+cvy6/JCjQEAbsS+llzdta6gaqiUk34dwIxFtc84L61yFhZKE2y
	 +cPMpe7DvRpAHJZmwJuVZ7daw4CnIvF8xi9rBlW9ns7A/22lzGdWq0hncq4pljE7l/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798626215;
	h=DMARC-Filter:X-QQ-mid:X-QQ-Originating-IP:Received:X-QQ-SSF:
	 X-QQ-GoodBg:X-BIZMAIL-ID:EX-QQ-RecipientCnt:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key:X-QQ-SENDSIZE:Feedback-ID:X-QQ-XMAILINFO:X-QQ-XMRINFO:
	 X-QQ-RECHKSPAM;
	bh=tTGPDFCaYI3XchewSCXZibuP0Z1TtJ4+GH0DKVBONmE=;
	b=Huplq3W88AR1tRXZKX7Hc3Hri0NVaEpLoFCIv2bPOyQJdvsA0fectbBfmdW+2fHPlUgr
	 +rMY9M7jUMjEmtfb+xeySJs0p961vfYVJSTk1vujVVVg1czOFIiuzoZEBMtw4C29BOKrH
	 Xo3QGl7x/Sbcy/1xM1hBqGaORWuN+X/MTDcdRJ4sygVYIx8I/HcfAegCuU6bk+RnOj2HE
	 7KpLcGySrAw1MhSLB2i8/uXRH7l2/e6GbPdVopmqigmGD7XmxV6VEXHaotNik38iMI37r
	 WE6kG68wXye7jZvoGqCZZvFDsTbj2AiP3UZT9Le/0f5DczqvfDtICHdY4BRpXpWQ28A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=radxa.com;
	spf=pass smtp.mailfrom=radxa.com;
	arc=none smtp.remote-ip=54.204.34.130
Received: from smtpbguseast2.qq.com (smtpbguseast2.qq.com [54.204.34.130])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AED9D606A685
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 10:23:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AED9D606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=radxa.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=radxa.com
X-QQ-mid: zesmtpip3t1798626204t9934ae52
X-QQ-Originating-IP: zre6eaMb5JntguC6iS68/vorFcdQGG60IrQjh0RGgBY=
Received: from [192.168.30.32] ( [localhost])
	by bizesmtp.qq.com (ESMTP) with 
	id ; Wed, 30 Dec 2026 18:23:22 +0800 (CST)
X-QQ-SSF: 0000000000000000000000000000000
X-QQ-GoodBg: 0
X-BIZMAIL-ID: 10052174718892033065
EX-QQ-RecipientCnt: 25
From: Xilin Wu <sophon@radxa.com>
Date: Wed, 30 Dec 2026 18:22:58 +0800
Subject: [PATCH 5/5] firmware: qcom: scm: Allow QSEECOM on Radxa
 rCore-Q8280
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
Message-Id: <20261230-b4-ps786-dts-v1-5-75d7b44a4204@radxa.com>
References: <20261230-b4-ps786-dts-v1-0-75d7b44a4204@radxa.com>
In-Reply-To: <20261230-b4-ps786-dts-v1-0-75d7b44a4204@radxa.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Luca Ceresoli <luca.ceresoli@bootlin.com>, Robert Foss <rfoss@kernel.org>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 Songjun Li <lisongjun@radxa.com>, Stephen Chen <stephen@radxa.com>, 
 dragon@radxa.com, Xilin Wu <sophon@radxa.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=943; i=sophon@radxa.com;
 h=from:subject:message-id; bh=K3uodKk4SUL6WPo8V1W7qS+TwYuuASj6S1S8wtpdfps=;
 b=owGbwMvMwCVmdFg0fe08Iz/G02pJDNkmt9tPrY0R3r19yYfV8+83L3qxttc+R0c94PsZ6eWzP
 lyvfffZrqOUhUGMi0FWTJFFIZ5hLntl7rWnYqV6MHNYmUCGMHBxCsBETkcxMtw4yjDNxEHwysOn
 keGee1i+uQg+EE9htskRYJ3oYFN15gbDf7+9Vff63v1t2rlxKePRgzO2aV9c/nNa2yn+M7abOFv
 3pTIBAA==
X-Developer-Key: i=sophon@radxa.com; a=openpgp;
 fpr=205F009D07796DD6E516752E32C31567AD9E324E
X-QQ-SENDSIZE: 520
Feedback-ID: zesmtpip:radxa.com:qybglogicsvrsz:qybglogicsvrsz3b-0
X-QQ-XMAILINFO: MorwW1vbY5CigvHVjIzLgBCkiUZbPjaYx0MgJdDxtPBIRX8V05unFTwH
	YOsNNphVTRpPvRsRbnUPCx2bqL5ABza0QJOgV0gZ9LjSEcB/hY4Q0ujIu6QpkGVyX3SXAGV
	IPrsMITt58iOO7hayxMxew5CWU8I2YNGIJwcs+Ny2p4GnHwEntzz+gHSbo2nDjz7X5MC5Bf
	R8hANB8rbtDMpvLJIVyMmUU/cjYIsmR6ucvDFlfp2VR7n1eZ3UgfzONzKb8mZxClsbDAZXg
	yFUbOzQoaw6+T9gEeItRRxEVh4Crrg1xObNa3sxVIZ0bQheLQVAnKv/Hg5GD8tn9D69ZkYX
	BeSD658DG4fpfsqsR0t32Vi8k2wvW9RZTkVvL77xta+i+UOcLkaUrQiLwuuHTLpQDM7FHrO
	CGL3tDjsIiVUZWN7wu5wQpxbLj0rDeO+VoT34vAZ57sR1pFgxk9K3V2Ab8i6J/IqAgegs81
	l99l4a7JYqgkqHW30HspZaur0tgSGHa/qnIZzfPfyct0oJ1zuJz0rqNHAaCpBwo38aagQb0
	qAefRQSe0L6Ri6f6ch+2whxcv06mPUPrMGaGa6VVdcdARHXo9Bbh6IQp69v6/u2e48vD07Z
	Z9X7puZKSiTpy5kObh+sJxLwoI/FGMz7lb2tuIK6DGbS8WXYfq+/D63U/MJLv+vTZwAdogC
	p+ewlZILo161i/+09KI9yGBj4fj/P6s/cTUosY4VePKD2gNpH6pS8sMbYqu/7dmgPYZHBT5
	E/XIzSOkQ6VtA/5q+ZxrLRie82UfkQt+G7W8Xp9fwUL+BNK57mO6hrPBwjHfOoeavU8Xhxi
	7iToV3IU+Ew3xgEdGRe9onP5x3HbFXdmbHj2fK0V5vLaPV9yol2JBRBz3QkNpdVRIQNNsFI
	7KqwVOJiuUptclfFOobxeNvtYy7Jb5NyHKjY5yAtKrttCnNQjX8eFrbMTMZkKprRyTdAbRb
	ut5CBwch36SEGFmymsv0oilahfB1YjTXLroql+ww+O7Tow8S+6FDWwEFX7Ur7unoZZMAj/T
	htD8PPd+mKdYH/5J6OkpWpk7YtEyTrbpItfrOAw87Hk+7hYw0LMs9FDSkDfsGkP3K+JGksc
	oGGobm8ccxYNdSVNAQsb8IDiNIs9yW5MA==
X-QQ-XMRINFO: OD9hHCdaPRBwH5bRRRw8tsiH4UAatJqXfg==
X-QQ-RECHKSPAM: 0

Boards based on the Radxa rCore-Q8280 use the Qualcomm UEFI secure
application to access EFI variables. Add the module compatible to the
QSEECOM allowlist so that the uefisecapp client can register its
efivars backend on the DragonStation 6 and other carriers.

Signed-off-by: Xilin Wu <sophon@radxa.com>
---
 drivers/firmware/qcom/qcom_scm.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/firmware/qcom/qcom_scm.c b/drivers/firmware/qcom/qcom_scm.c
index ee2d801892b0..862db6779093 100644
--- a/drivers/firmware/qcom/qcom_scm.c
+++ b/drivers/firmware/qcom/qcom_scm.c
@@ -2273,6 +2273,7 @@ static const struct of_device_id qcom_scm_qseecom_allowlist[] __maybe_unused = {
 	{ .compatible = "qcom,x1e80100-qcp" },
 	{ .compatible = "qcom,x1p42100-crd" },
 	{ .compatible = "radxa,dragon-q6a" },
+	{ .compatible = "radxa,rcore-q8280" },
 	{ .compatible = "samsung,galaxy-book4-edge" },
 	{ }
 };

-- 
2.56.1

