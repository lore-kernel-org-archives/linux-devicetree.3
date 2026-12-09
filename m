Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854067;
	b=z5n/2yxAnhWcaDN+c2lFDhR1vO72auiAJLgjQZHy9NwOqR6YaODpLVfn34xHLey58ytZ
	 UIuD2zBkmTCpOnlosvhEoEgp8yaUyhpO+umub3N1LXdajzPKzY5X/CSARt2tpPc0g3LGf
	 dHTvaZIHO3kMh7h3BvM6hJEbzK8EAh73oukcM6s26oKwLlkWV3SuPTXIYoKVcctGvoPKm
	 yqSFrDgBC/MURBGiRZVcoXwbBOh/YTzi1g6YbK/xgaYD57lgDwxiQE5bYsiV4+QZ5MbBU
	 0T74jkJeYf0JX8MljkpQ70qH7soiKHAU+7hjlIOTyOHHF7lUP32R9WcIx3aeAsHlH+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854067;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kEHs053YBGLFR37f3TL6K1zD8A8gvZQsoYNKsaN+bbM=;
	b=rdP5e6xb2V46A/Cb3PyR+ZxUq6rDpsAG5ASBRqZ5MqC3MqCmdh+q0/XGHZVaZlgIURwb
	 QqhBeEFIqtg7m3eEtBfnn+pbtxuXE+SFZ3Q+I6g1fn0XhMOdee6zs10WZLimc8RYmcgUX
	 mqzolznNLDeTddO/0A56EsUeorR5Be9P1Xvs7R1B74jLHZlESE+CoMEN/hihTHswpy/7c
	 c2QT7luee7Vk6I2eWeRRNZwvfxZaoX/0j5W8W8tMTK0my9Io9DbU3fT167DjKMkzYH9jv
	 Eb2Qj6/kGNYwBTEOH/jmn8V+1iCBRzH3PQ5akAQMs1MflWtf9nfOu/HtHbuU2llFlhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eF36rYME;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6918C606A31D
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 22:07:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6918C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eF36rYME
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5552e47aaaso4348166b.0
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 14:07:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796854066; x=1797458866; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kEHs053YBGLFR37f3TL6K1zD8A8gvZQsoYNKsaN+bbM=;
        b=eF36rYMEoO0GeXJyGSA+3RyGEJrW2WdFBZR4xk47/VzUq6BCgTy5grL8Ipp0+4IbDM
         QVlAFGtivSB26aRlTTVNEC64dfg+TSvd0BeDLFui+E3wVKZ3PR4i4Ty+DHRh5iUq/MAv
         ZAKJQNFitAPwNQD8T7YLtPZDeq2m3huOG5z1Xkha95zMRxG2Y0iVDNl/ladTk3Z8vGfZ
         lWqn9qbNCb71tP1NaSJzX7VBC7HL+36lq51+7TJDl0pO472YV6EZatVa3Kl0BAX7eXKN
         2CVS6R7w+LiwZnLnxObzOh77Hm8xWCY5Mp0XPzpT4j/bs/jP4eH0UIBvF9U9wJuPAXhX
         lkzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796854066; x=1797458866;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kEHs053YBGLFR37f3TL6K1zD8A8gvZQsoYNKsaN+bbM=;
        b=RXAtDHzCLYIrV1qHrTI6M6emLnB7lf6Cc8TjO7xdmSXnAbpRE6px2vE9D55ikz/MDF
         3pXzjTXbjeidjzionZsclUyp7CFEtER27luL0jFpIByJKXdIpjLaEsDXji1TPnUAUZMA
         rPAlRVcyPZdxT7vY5Szbs1RyCoEJFgK7OyR70jT6jqOQUDAzWu8qdVD+FDfBf7ekSqF6
         a6JQAHNOzVYVG2bcPUNNSR0kPoB4vLdwE7XB0LvHybWEZQLGFIwOS0H1Wa9GqWq1rSkA
         vwkNR8kI0FJ5VQUmXVyTMI+P2JbrLuhiVYTEUIMa6cWCS/6rB1mXZwT7Sxw/riwEcq40
         /rdg==
X-Forwarded-Encrypted: i=1; AL+hErFYV6pekuWVgsrb5qr1YAZ7NS2afsjW+TuBAmfiP7zuTkYgw1SG6g1JSbkXz5MnMa5YLXHOHwEOWiTP@vger.kernel.org
X-Gm-Message-State: AB4q+uFHUDX7LQMjJ771vvx4ZRsUh2GtxqwNZFCUfMx1OQP6/RVQK8BS
	gyiPSeCcMcvKdpqCDtRbrDWRDecb0jVSeghytTEXBxNbCy+L1m52tr/i
X-Gm-Gg: AZFdTZfM5R44vFLHuY9WaNQhg/yDArgnQPovpF2lFNaCgbWa94//wvz80kF0nQRqEq7
	Xch+krgCNhrAHmeB79WWpFTbVkmLBQA69goW8P4oIbECZ39ukWS+SzslWzEFQq1K5fhMSUHuMBZ
	VK9CAWUK4BdMEPYpnFB6r7rt4QtciYny9r4vuOEWqlxmiYUHD9nVIgfpcfS+yiAc+UodRoLYL7P
	s99/IxXTxNg02G7zr8zvyM/gdPQQtoK0KKtbc9ttTTKPkYgVVeFILDhGMRBpyul2tCmfuaRMALO
	JgSyRUq2gjBsW2cCbdPO/JIkPAVluQaVjy3u251yqdTvcRDHTXamCXkvSN59jcyjj1jaPxKlS9i
	iA1HrKdVnUT1+tvCrSXcRLTkPfABm+VfEYSqXAal37eO0d2faAeN/6Lyvm75s4S+1izsiMN/ddV
	jsn9rQMgAc+rJ/2PnuAWC5vm8koA/ldoOTDedZcF51miQlM4N2tG9b0VNYGpOD5eTYSqEobqbJz
	8lzt4+CXPgkw6DIm+UXIpFCjJjw0HySLspG1gHtCWqi2RMauablkZaz/4lx1bRP6qzE2yuAHacF
	8wx4rxVUIWRRhFhBRYbdQKAZPg6S8EcKxUB8A5ujxnk=
X-Received: by 2002:a17:906:55d1:b0:c55:8c17:3781 with SMTP id a640c23a62f3a-c5595a976d3mr248543666b.2.1796854065774;
        Wed, 09 Dec 2026 14:07:45 -0800 (PST)
Received: from crispy-cucumber.local ([79.133.247.80])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5597bc7c13sm116321966b.20.2026.12.09.14.07.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:07:45 -0800 (PST)
From: Erikas Bitovtas <erikas99876@gmail.com>
Date: Thu, 10 Dec 2026 00:07:37 +0200
Subject: [PATCH v3 2/7] arm64: dts: qcom: sc7180: Mark ADSP as non-secure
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
Message-Id: <20261210-sm7125-samsung-remoteprocs-v3-2-1362e367ffa3@gmail.com>
References: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
In-Reply-To: <20261210-sm7125-samsung-remoteprocs-v3-0-1362e367ffa3@gmail.com>
To: Bjorn Andersson <andersson@kernel.org>, 
 Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, cros-qcom-dts-watchers@chromium.org, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 ~postmarketos/upstreaming@lists.sr.ht, phone-devel@vger.kernel.org, 
 Erikas Bitovtas <erikas99876@gmail.com>, linux-remoteproc@vger.kernel.org, 
 Vitalii Skorkin <nikroksm@mail.ru>
X-Mailer: b4 0.15.2

From: Vitalii Skorkin <nikroksm@mail.ru>

Mark SC7180 as non-secure so user can run arbitrary programs in
non-secure contexts on it.

Signed-off-by: Vitalii Skorkin <nikroksm@mail.ru>
Signed-off-by: Erikas Bitovtas <erikas99876@gmail.com>
---
 arch/arm64/boot/dts/qcom/sc7180.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm64/boot/dts/qcom/sc7180.dtsi b/arch/arm64/boot/dts/qcom/sc7180.dtsi
index edb5575976c6..81aa0edf9dd2 100644
--- a/arch/arm64/boot/dts/qcom/sc7180.dtsi
+++ b/arch/arm64/boot/dts/qcom/sc7180.dtsi
@@ -4026,6 +4026,7 @@ fastrpc {
 					compatible = "qcom,fastrpc";
 					qcom,glink-channels = "fastrpcglink-apps-dsp";
 					label = "adsp";
+					qcom,non-secure-domain;
 					#address-cells = <1>;
 					#size-cells = <0>;
 

-- 
2.56.1

