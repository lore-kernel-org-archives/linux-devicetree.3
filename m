Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155820;
	b=fRr4aFnbuC4zrddkfJCACG8J/D375Mm+/aBBAm1bNHlQVmaMHSSGt966Y6QL518gyTvo
	 lT59W5ccrXtOn9QgBGrQpx10sBEgNr+pWafDj1ms0rFjdGjdQs6b1vZExRawqi/UcvGwC
	 vyz08p4TEdbVfX+PbgfuNA/nxwzkZL/FvcJVYJTNK/9jHnAbRCvv3YRg+PJU81KYWfeZ7
	 PFr1oMmhhpHYcbRMQ6v2/2xEiJRC7YK1C+WLyYJ+HAsonv3b1vy/NTgDCzkCoXI7aGE0F
	 6u+m0wnA/Iw/PziClFH7PmytZjx5iTwDvzAISwt1JDKWbOTPB4X94tZLxccRmsBD9XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer;
	bh=YQ8N9lrkCBm6g5O+8A22MhXclICDJr3w2WLdfhFanRo=;
	b=tB0KaWj0dfOI1zyYL7yroqys6LAE7LfLaaSkL7GKlrB8yLOfEjqMhTn2u3NWqLVafgyO
	 smvTqAnafPYfdpaU6P/IVt7UTP9Pi2c5hX0wvzeK+Pc+Vv+1PxQHgjOTxPryOM3ZtPGJ7
	 c5+w6j/NrJ8eDzcfwWdn6j5+OHYMBRMuQVDunJkHLbpfou5q+Qf2NbiR68xCTD/b3SSJJ
	 CT7D+3PXVkHb4X1jX0HiF7XFgDFUaSI1pTgoezHbjzpbyPK9NWpmE/zXOAKqT1eIxe495
	 89oavom4edDMRDy7YLvUJ3wklKe8vR83yDKiDHMYIhut3UCu6GMeR0P35XFZ3PXZbGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A760bJ0E;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69FEE606A32F
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 20:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69FEE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A760bJ0E
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c516a192844so1465483466b.1
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 12:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796155819; x=1796760619; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YQ8N9lrkCBm6g5O+8A22MhXclICDJr3w2WLdfhFanRo=;
        b=A760bJ0EnmcGz2k6aiMQ7vdL8TQuUiK1R050/fn5apyNlfWwT8LzAyJCKYh16zY/bs
         aZ/yNEkDWRW/G1JtRx3AHpo8JK4/wIMKzXyHumEzbVJn5sKiiwJ2fu/wZ7QixGG4UjOk
         PJBegTedxtU0OyNhWWHoNs8NxG41wkDLlhQkkzgVz7b/4B9LzxSWRuSwH3K80q3zkuuf
         kPPtNXqPYmwxy9DqLIdEmSwAfO2t53SxjbNZuexOwO246iqWI7RGzLrPkXMPx9pU3sFo
         ENI1O/GCB0r8mlVr9h/pNXewFJSbYhn5oKniteQecqw1HPLXdkGEIS8ynAFpdy+JEUQw
         H34Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155819; x=1796760619;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YQ8N9lrkCBm6g5O+8A22MhXclICDJr3w2WLdfhFanRo=;
        b=E/j67B9HyGc9rOy/gxT0bQU5ktnvltmvWARHcJtgJuc6tMPA045QP6Ohs18y0DXN3q
         xx6ooDdAQ5Q5oXTMvKUvqLxK7DzmaocQZmUPDJ7aXuphW3FdeJSeoiVqWTfUdkJAGEH1
         9XQEKb2bc2XBWJEiLiyv6W0TFhLmK/vAxmmu7jZXhbuyHVx5GpMZXI+QtXIh1tJxmeun
         b2HG3pddWFBjilaYvhTq2qIcGMNNoYL+nHUXSLzYIcH+bWtOsIilcj29Bc/mOglj/he+
         hAKKHCPBnYVMJIXLI73cgWp0PlU9Bh/2b4qNm6Y0rqT0XuFBVLpG5K0nCRRkqqk/2qn6
         4zSw==
X-Gm-Message-State: APuU4Z+UPlLQYrIEpkgHqmCaAE8+TYU10JvUXaUGd0L3ttxqL+ytR2cQ
	cn4fTfL49SBDuS3An70V1G15mTgSFtzheFmC+gEh/QasP/iTbLVq0zGE
X-Gm-Gg: AZFdTZcA+7/TOoGTKbfDgx6Pw5CBrV/xiQHQ1PJ39REKNXBrWf8zXf0ovGD7ef3OMjj
	eMLYy81V6A/k4aQClgPIh5oU3/to21zJmXG+SXHDKzzFnEo+GGBYt+kbEX5k+kZyDQ8i3SY49Dc
	48/L0pgtce/INbvqy0V5+fSHoEvZdB+ZDAl+/AZW+NDu3iEeHUNEU/2V9biusJcxj28zyabOCcX
	5E7OsoLNiib+se1kDAVElfzwJYQIrofTLHYvFiot33X57/9tqsFp/TIvCWxUDPmfzxbxdp72WR3
	m9wWMKbf1eotQYEmYyV4t4F8CCM+u3sI0TgzJNsFtOTEnISM2pX8+UXiexyd/mEVsTo4OjUXJgb
	FmtSc9GduQ+MRD58TNoqWM8fBblQBbPw/rOL6Y/sFBp821y8IyVODshtYwoAVnpIum0+uQUS6IW
	DNkOlCKBluxz7+VMMEGMihAuoaFxYdQN/LmKk2JzdR1iEvAQA0+JOH2fHVi7YYzRy9NeK26Q+oS
	uQHoGxeYgZ85dE/QibetI1No6nioj3HBY3MO+4lJ9Ye6Xr4T/PB28Zdg73dGME8PbMEnabAWHJ+
	cwrcxTXywmooPUWvAzPaTZ3A9vPYYAMTLNVTdEA6e4Ot4/QL+whn0ZVAxaqQNBBKQg==
X-Received: by 2002:a17:906:6412:b0:c51:24eb:e5ed with SMTP id a640c23a62f3a-c513aabb094mr2216652666b.42.1796155818722;
        Tue, 01 Dec 2026 12:10:18 -0800 (PST)
Received: from [192.168.1.100] ([163.245.50.13])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c51fd431524sm299863466b.32.2026.12.01.12.10.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 12:10:18 -0800 (PST)
From: Alexander Letuchiy <asalde.le1@gmail.com>
Date: Tue, 01 Dec 2026 23:10:04 +0300
Subject: [PATCH v4 1/6] dt-bindings: arm: mediatek: Add MT6895 and Xiaomi
 Poco X4 GT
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
Message-Id: <20261201-initial-mt6895-v4-1-a7079f1d94db@gmail.com>
References: <20261201-initial-mt6895-v4-0-a7079f1d94db@gmail.com>
In-Reply-To: <20261201-initial-mt6895-v4-0-a7079f1d94db@gmail.com>
To: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sean Wang <sean.wang@mediatek.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, 
 Thomas Gleixner <tglx@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-serial@vger.kernel.org, phone-devel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2

Add the compatible for the MediaTek MT6895 (Dimensity 8000/8100) SoC,
along with the Xiaomi xaga board based on it, which is sold as Xiaomi
Poco X4 GT, Redmi Note 11T Pro/Pro+ and Redmi K50i.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Alexander Letuchiy <asalde.le1@gmail.com>
---
 Documentation/devicetree/bindings/arm/mediatek.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/mediatek.yaml b/Documentation/devicetree/bindings/arm/mediatek.yaml
index 26f096587631..13e5c31cecba 100644
--- a/Documentation/devicetree/bindings/arm/mediatek.yaml
+++ b/Documentation/devicetree/bindings/arm/mediatek.yaml
@@ -72,6 +72,10 @@ properties:
               - archermind,mt6797-x20-dev
               - mediatek,mt6797-evb
           - const: mediatek,mt6797
+      - items:
+          - enum:
+              - xiaomi,xaga
+          - const: mediatek,mt6895
       - items:
           - enum:
               - bananapi,bpi-r64

-- 
2.56.0

