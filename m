Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469529;
	b=GPQPWgmqCsqV1AZ/ppoRB+ed3dWacK+cWOyMKgjKfytzVLdb87mnzGVjtRdSucl3HR15
	 Zu5CJRIJm5SykyH3X2I+LsXrCfVFAVsTG+4SuoksCQ9KOUr1C/n11IjG7AKPb3vZU2ekT
	 BmuHd+eRvxqNptrflkT/t58zSK/aC8N+wFEyLZeeKZArOe0sNiHZFikjv4yV9VbWsRKLx
	 rwT4URB0OYIdHv1DkpyxvyfQ7pd8fqDdeBYZsMel0lJYo+pazsKueM2/59Gfi0dzHM4sI
	 BWCKic8ktVFOQyMn/yyxrSM2OLM808JiLFyoX6eLEXhZu9Z8cos33kpZSRA1tvo8+rQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469529;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=3SGOOQrxruvJukR5IJtYNzNZnBdAdp3MABO42EINNHw=;
	b=HvE9HpFTQkMpwrd3kFusF0dXXuO6chvzhT+mdeexTkj880xH6uGP8oe5tlnvbFb4Cgyo
	 n+9/f7JMG7U/OVr3C4t1cLQaZqLkAd16/HX36M1TmKLp0tqSCHIoOdlw0iTwHX2zo69JK
	 8OzES5KIyB51tlIxSMlaSXTdRcM/RKSdMRzv2K86oSSm4Ii7EHIDpvgMKlnzUN+uQMrRY
	 zhClxhfgo2l9ExEkUIFAFdCWJf2rpn0jSoo6mwJ1j+QyoSTgpVzRIIsWZJ0w4Bv69zZ7p
	 /PeCOFshpGKAfx4uHxrcHIbUu/lqkjwIVZ9OEG4OByxJHKPqh206J6AzK3ouNYJZimw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rZH9LXNa;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FAA7606A682
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 14:52:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FAA7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=rZH9LXNa
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bd8494ac86so49651895e9.1
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 06:52:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798469528; x=1799074328; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3SGOOQrxruvJukR5IJtYNzNZnBdAdp3MABO42EINNHw=;
        b=rZH9LXNak44eC+dwjKT9dntzwa6nlU4IOYksgjujJ1sd5F0kP87F0wH45NU98D2fmV
         rBYqd8d7CNnW2ZkArhPouL9DQtsG1SCYkIIapxrFS1tc8FTxNkJOdQM16FbinArE9ej1
         hW2tfX8HUba27ZXmavYCpqkbTj+ZwvsKhG85vbWo1Z1cQPR1tmZl6kR//AxFPcBCdXmY
         +ELa7b7tuyqBv8ic7oOR5ULUqYArdmLSl/VJHphBHX4HsAsu+uuDfDwvEEo9Pf8e0ZNi
         1f/pbtAcGUh/VAFs+6ZLAW2G/7J9Kgo+mbWaau1MexEIg8mQYJfEgYZDxg2QXE9DSClv
         eYsw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798469528; x=1799074328;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3SGOOQrxruvJukR5IJtYNzNZnBdAdp3MABO42EINNHw=;
        b=lQCIPocWTDbmzRUylgLexAnKW+u7K7zxHv4ChvWdjGqCtBrkciljMRvT6zja8pTSH3
         cRyyM4Agj89v583wCCROoQq0uwn/rRXkco5xYnTpXJS6HMEAJUj7M1IQpCBv5WG2c/Nk
         jj529Wyp7Xm/W68G9vDWvs2bVr3YDlLMmbmzctt16iI7oJvhy7SVqxw6fekzgFjaP3Y8
         b4u14hZPO0vUE1W0A+mlgz5OLQsxAxIwxJc/Pxg6qW/nPj6xwpJUSrgnqaJMGW7XRkwt
         8p2WdpMJr2WBERdXOMwqhl/WEBPVBc/YFY3boHM2cCErcHQfN2g40G4PmRNH7xqCfsPT
         krkw==
X-Forwarded-Encrypted: i=1; AL+hErFAr+dj7LRz+76uxmo7LhM6Xa1WYCeEJPDz3sC4tfXQ2O0hoolHyrN0eNPQq/7h/9cvEDLXjHcVyLfx@vger.kernel.org
X-Gm-Message-State: AB4q+uF4MmHSawLf3yrEbGhdSFlwe2arhJSLoUuE2B0kNEQNXnaAUA2V
	OI1/0H/DkO7Dci/n4cEXjNSgIdeJ1CQZlork39VJneC/U+byzURDh37iYJsSmsLGZR8=
X-Gm-Gg: AZFdTZdUu5Lc2bqDZH3jZ3wpfrqL5nooEB0+tSWmzthkmvHU1ABGz3HcuM0vIsJ/n9T
	JZZaYMzImps2LQ48PUj3gkYbcU9ZN9l8d7CtrCv7F5E1jbGijPN0cO5l3Of/isirzWaSNzDXOel
	zo4fZgmPK1E6CMQIchfk/xlVwv/G/oGd+BVe92rcm+Kb9bziy+n0GzBkn40ERWTBRuAnUtMWCRG
	TOfXy8bdEWZ7cvZ8h0IEefXDRv0RD5GH6d36MzFmoz1jkwwhMVkSGidqWPhcb5uJCbo4sFKeBTo
	W+2/2ahSZjIn7lS4rklSDMcR03F0mVQjDQZFzMkR0JWIdmryBrpnM0udzZ+Smbs98RMZ16oYl6u
	waGhBi+3xvSXFjE56UDQJdn5Yz6eH+rPWEFfHGo6NGd4CHIogIH40hNNgE7YimLUL39sD7ubO/V
	210WaOAy2/W+9Akm8i6TxnRI3aHpCefPvRX0+WucxT4WYgas+DnGFDhoHImtnNVUav5noGznyv3
	U0yN0GsFmGBhbEF5vNvZ+8Aa9SOHf4o1T3zzLG9I8Oa3rvmsDiC7CgJQ/AzVoypdo2N2oZlhAGV
	gXxJmft0alYoC9FQJHuzrsJdUXlb5vEFgQ9KIoROrnC70CY39E+1FNphwWn+
X-Received: by 2002:a05:600c:620b:b0:4bd:895e:519d with SMTP id 5b1f17b1804b1-4bdcf8b5e12mr302025975e9.17.1798469527632;
        Mon, 28 Dec 2026 06:52:07 -0800 (PST)
Received: from [127.0.0.2] ([2a02:2454:ff25:4f10:b72d:660:bf6:9ca6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3635415sm364823625e9.0.2026.12.28.06.52.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 06:52:07 -0800 (PST)
From: Stephan Gerhold <stephan.gerhold@linaro.org>
Date: Mon, 28 Dec 2026 15:51:49 +0100
Subject: [PATCH 1/7] ASoC: dt-bindings: qcom,q6dsp-lpass-ports: Add PCM
 port and clock IDs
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
Message-Id: <20261228-qdsp6-pcm-v1-1-27884c52e380@linaro.org>
References: <20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org>
In-Reply-To: <20261228-qdsp6-pcm-v1-0-27884c52e380@linaro.org>
To: Mark Brown <broonie@kernel.org>, Srinivas Kandagatla <srini@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jaroslav Kysela <perex@perex.cz>, 
 Takashi Iwai <tiwai@suse.com>, linux-arm-msm@vger.kernel.org, 
 linux-sound@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org
X-Mailer: b4 0.15.2

Add DAI IDs for the primary through senary PCM interfaces supported by
Q6AFE. Each interface has separate RX and TX ports, similar to MI2S and
TDM. The binding already defines bit clock IDs for the first five PCM
interfaces. Add IDs for the internal and external bit clocks of the senary
interface so DT consumers can request them as well.

Signed-off-by: Stephan Gerhold <stephan.gerhold@linaro.org>
---
 include/dt-bindings/sound/qcom,q6dsp-lpass-ports.h | 15 +++++++++++++++
 1 file changed, 15 insertions(+)

diff --git a/include/dt-bindings/sound/qcom,q6dsp-lpass-ports.h b/include/dt-bindings/sound/qcom,q6dsp-lpass-ports.h
index e6c792d9312f..c690941125d2 100644
--- a/include/dt-bindings/sound/qcom,q6dsp-lpass-ports.h
+++ b/include/dt-bindings/sound/qcom,q6dsp-lpass-ports.h
@@ -208,6 +208,18 @@
 #define AIF_TDM_TX_11		202
 #define AIF_TDM_RX_12		203
 #define AIF_TDM_TX_12		204
+#define PRIMARY_PCM_RX		205
+#define PRIMARY_PCM_TX		206
+#define SECONDARY_PCM_RX	207
+#define SECONDARY_PCM_TX	208
+#define TERTIARY_PCM_RX		209
+#define TERTIARY_PCM_TX		210
+#define QUATERNARY_PCM_RX	211
+#define QUATERNARY_PCM_TX	212
+#define QUINARY_PCM_RX		213
+#define QUINARY_PCM_TX		214
+#define SENARY_PCM_RX		215
+#define SENARY_PCM_TX		216
 
 #define LPASS_CLK_ID_PRI_MI2S_IBIT	1
 #define LPASS_CLK_ID_PRI_MI2S_EBIT	2
@@ -318,6 +330,9 @@
 #define LPASS_CLK_ID_VA_QAIF_IF0_IBIT	97
 #define LPASS_CLK_ID_VA_QAIF_IF0_EBIT	98
 
+#define LPASS_CLK_ID_SEN_PCM_IBIT	99
+#define LPASS_CLK_ID_SEN_PCM_EBIT	100
+
 #define LPASS_HW_AVTIMER_VOTE		101
 #define LPASS_HW_MACRO_VOTE		102
 #define LPASS_HW_DCODEC_VOTE		103

-- 
2.56.1

