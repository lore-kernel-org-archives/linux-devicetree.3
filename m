Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796631212;
	b=d6xoS0Sv/8PAdNWxg7xWS6z18yxRkFqFR7Gf9gH09r+9IkbB9+XkBwQ6BM3V5kmKlmtb
	 2HuZCFc3cV6ZcUrmrg+DjzHVW4hJ3Hua6f+iTkzuie7rgXBcmEO/6GaD+L3QHfd5RZGal
	 nYyydG1HBZocLshJ5+Hxrt40Eh04pXCx+MZTwhRR7C1fxgPTS2QsOSSz6aw37LyhFFZVQ
	 pjG7zH1BeqqiPUfrLtkB0Unbl1JDbNhM7/Asf9KpbqUXE2Qu65EVAshQCcKzTUqHGJfyc
	 vk3Pwzx5i+iQDdA3ObAU3Zn4ZuZAwrMJqj/Bt4/9c7OmduHh4d/7LcIcEKT3JRxBWlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796631212;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 Content-Transfer-Encoding:MIME-Version:Content-Type;
	bh=4Uz9hcAMeiFOEWLZQeQduHTtMTs0QDj8OOgLb7NrIpQ=;
	b=EGKEBGluA1k0rTnuEy/28ariA7fx31e/MRD+Hoxks9Q5Xf90lEKgjSEbLO5v6reOquvn
	 G2Yph1qSgN7jneUYP5K+p/+5Uc78INcpynhUGnSVFQ/1/7QNtF17yB3HebfrIzS5IQisB
	 u4BNXRD8NBT7NrITi7CwUqLjRgzT79gAxd07m1tzBlzF1lckMT79wNlvtVASU6U7AY+p6
	 9AB86AK7VCaZzvdt7EMCYpRIEoLT+xv28IqKicDy05jf5O+qkmVprRLzRbbJXiTizByGb
	 7oruxq5rz0AAxHp+WdN9JMkTUqYhx9TIfX06VOm26VQFe9onlrDBYkmj9Z9VUGkmqgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Owmu/gAm";
	arc=none smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 538E6606A321
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 08:13:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 538E6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Owmu/gAm
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3b02ef6d489so2447781fa.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 00:13:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796631210; x=1797236010; darn=vger.kernel.org;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=4Uz9hcAMeiFOEWLZQeQduHTtMTs0QDj8OOgLb7NrIpQ=;
        b=Owmu/gAmeTuL0R6uyf87eaLIZyzsroVwQ41cGYhQW8KBI/Y6inopG2c8xwJMTqHUm/
         Q8V5z+KCpvw59uJHHO6/sElCuPps3QGB5VrEO0iQL+NQw1y95DNuj8GIbGhVoVE+Dtz3
         +eXUOPT6nyduIV+/zId3zGIZ6cU/ChyBOutgP7uSGyP2HPAEtTIAqqWwWeuE4lnwHmhC
         w4Qe0yqHdXJqG6X6LjPajTwB7Ah4kAo4CKk1Gi+0OUGfF/7ZYOZ65dA3sN5Wttoew23M
         ZKGHVzxjEbBEAYfzz3deJrr3VPWj06lc5oiGiPKyfvlLSnxoXRLvbEQmt8usqyZ73oi9
         FaMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796631210; x=1797236010;
        h=content-type:mime-version:content-transfer-encoding:message-id:date
         :references:in-reply-to:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=4Uz9hcAMeiFOEWLZQeQduHTtMTs0QDj8OOgLb7NrIpQ=;
        b=atc06XrnwvX5ZgKhuaX8wTttECqRySVuGAKB7ppyBf6mu8lgyH5PI3/GwIC9RBaAcu
         41NhVZUzZQMvQRK54QK+xVAAV+4CKOUMY20T+6Gl1gl8QLmHXOW5mfKtAon+sS64kQEE
         kTGYa9YawAzuNdmS6PMMKsc4EXOkXM8vJlXGL8BTYCdIrtKrvKp1L4DQEEz8A1GGwSJH
         PzLmzJ0B8w0/30lXvUqJe+IIiZ4XMj8FpEeBU4Cg9RJZOhq9MSlYQ1VaP0cyHU7CtZFB
         y3EaYE+chorSF295rF8sg6xXEegY2BLjq8tAnVegul9x0FFwbWKAxcdpWhDpvUT2Pe1O
         N8Fw==
X-Forwarded-Encrypted: i=1; AL+hErEDrB+/6MSB/3+zS1Cu8mFg2SuelE2P2HVgMLQ9YFo1Xn9aEw14kEWsqm5+TxaTEbShGmmXV6hwiRdD@vger.kernel.org
X-Gm-Message-State: AB4q+uFg27Lp2h0qs+sRZVt1QeFNT9F5q5BEjzopjskJvBdLn632OwVc
	93av4myeLfTykE9eVKNwiZV2omA4UbueiC4Z2a7ZXhz6XDl1duMkZmQj49pGmNz8HePRcA==
X-Gm-Gg: AZFdTZeTnzhORbYQVUeuvyta8+ksYjEYo1OEe9XZQsY/qkzu6CphCsQrNzRhFCHryVa
	zLmbjzWN+KyQI9W2uIIGDu0qCLKQGXe/ckQ4WRZSWFsfk+f7+sUm0C7T1lJjvgHnyoIXjusZ9OK
	FwoxUAW3dR6h1rmoxb21oywnLdKr4MQ10iGyAW+qD5DJK4bsg4dxMR5Yd6xHkpkCSFShliMermN
	31fnNdBZdof9hGL52M/T0APJaK+y/zAhvm7mIVBvYtbE3wWn3LtFVWcI2fdnKBJ8f8jw1o+4I3i
	GQ86c5kTi2kQHPU8S1ywin4OGHK6/Y40L9MnZDjJHU8Bvxlnj/lR8M+NNuRduhwcU8Q/mt1Vt9K
	5/jmST96fTd6gU2l78u+2BXgL3I6n2BpFwU+dxzdAEldL7Q8d2euxTN0N/J0qPNUAmwdoA1iAXm
	vaBJQysHdF8RoRAMlmNjSQFhYMJBcb6mbrdq60LCq8HtYldH98gIHvv8ENQ09mhYaY5DEcQ1Rt1
	v89nbvBwGZ12fsaCWQ+fjXBtJQ/IuYNg7+m0A7XXmyvqmJExXLheFwBnJ4Gg0KSV9YwakY9zZ//
	ZNm1ueZ483ZCVg8ULI8Zu1TPLB6iDm/xAOcznQtPZ7Wyc90fB1B6lrM=
X-Received: by 2002:a05:6512:3e09:b0:5b6:1a7c:59dc with SMTP id 2adb3069b0e04-5c3861d34e5mr2393010e87.54.1796631210330;
        Mon, 07 Dec 2026 00:13:30 -0800 (PST)
Received: from [127.0.1.1] (ip-024-180.users.dtel.ru. [91.210.24.180])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c384a77737sm2745825e87.46.2026.12.07.00.13.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 00:13:30 -0800 (PST)
From: Fil Dunsky <filipp.dunsky@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Miquel Raynal <miquel.raynal@bootlin.com>,
 Richard Weinberger <richard@nod.at>, Vignesh Raghavendra <vigneshr@ti.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Philipp Zabel <p.zabel@pengutronix.de>,
 linux-mtd@lists.infradead.org, devicetree@vger.kernel.org
Subject:
 Re: [PATCH v9 2/4] dt-bindings: mtd: Add Cortina CS7542 NAND controller
In-Reply-To: <sashiko-outbox-252486@kernel.org>
References: <20261206-b4-cs7542-nand-v9-0-b79bd1478bec@gmail.com>
 <20261206-b4-cs7542-nand-v9-2-b79bd1478bec@gmail.com>
 <sashiko-outbox-252486@kernel.org>
Date: Mon, 07 Dec 2026 11:12:59 +0300
Message-ID: <179663117930.8.2852002563278913198@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"; format="fixed"

Thanks for reviewing the binding. I made the register bank and banked
data aperture mandatory in v10. The binding now describes the shared
flash block when configured for NAND. The Almond+ has one instance of
the block and one NAND device, and the block's registers, clock,
interrupt and shared reset are described together.

I agree that the same resources should have one owner if a board uses
multiple interfaces. The flash type is selected at the block level.
I do not have a verified board configuration that uses multiple
interfaces or enough information to define how they would share the
registers. If a parent node is preferable for the NAND configuration
too, I would appreciate guidance on the representation you expect.

The vendor implementation uses SSP DMA queue 5 for NAND transfers.
I have not verified the DMA controller binding and specifiers for
both directions, so I have left those properties for when that
interface can be described and validated.

v10 is at:
https://lore.kernel.org/all/20261207-b4-cs7542-nand-v10-0-cf1eeb051708@gmail.com/

