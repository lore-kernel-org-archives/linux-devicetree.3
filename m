Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797451167;
	b=PiT5FSRNojWkP/UbXU0GhAom8NuianoSsvrH1IVDC1fMy6RrE8OYwZMNQL3zbXtbpVN3
	 JKkwSu2NrZEemlqvjsayIV0YSVhM+Gu+qAsgDD/na+EIs9JsHHIxiey23CjDCFN3bDbCy
	 xNld+m7gvGDxTme3kfdpi9T1Us/tWYpRmRj5u564afTSUGp46L819uY2s5gh8Iv+LbOw2
	 1/ojkCfTUS/G8jUr4qtXTLToVwyaE4zUTTbPg00s0XO4dJklf/JqkZymq3/ZWwjuDfTH1
	 byKMxW8jGZ6TkuAEPPiEqgQ3/pxAUjg8ahkiMYIEz/FKz6ToNB33ynIHuq5bPw6HRSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797451167;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:X-Google-Original-From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=KTRm5fGT4omEPxEGkyFDXDcNPbTlfaVSamLoWdpZHlw=;
	b=w6QtZMhykgFqz264x+01W8qsSjN9j2Z1w4Pupt9tKZT1vyqPI+VxMIWOxQIdepgDCB3u
	 c2wnXL0K/rD48Af9mBqiVa8k/+mAaabsofBhGboRlxCbydXz8B/qHyoJWpyXyo3gcoXF6
	 0pYV7AILPPE54Y4QIeWVrAjriN4oAf/lctaruKqutDAeoG5zMpefheOn9VuGN8Rdgc4t4
	 sAiAI/zk0aLC2CFUdVUbyUEDdnhDPZ5LgV22nfW86+OvMUPM0xs4RfP1aZCWuzmZL2nvU
	 wa49Rex3MgUyOj6z1JzLJFcM3syDZOyowpgexX40zfr11EIUgmFvYs1A1drRY79iI5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G7eKTm2l;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04962606A31D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 19:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04962606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G7eKTm2l
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc37c1b6deso110775e9.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:59:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797451165; x=1798055965; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=KTRm5fGT4omEPxEGkyFDXDcNPbTlfaVSamLoWdpZHlw=;
        b=G7eKTm2lOisOViEZT3vQOGcBKiIaJ+CqHvjIOmy7doshlH9OfaWIYeHDFIM4LdVxWr
         3u8phRUSCim2kctez12B9OqINHMvRlaK1//nSWoNhfR5SewlDkuwAMn9hk+E5p4dEu/6
         7aWRg3hOlSaUcOBkSoE3OKX5s6s+EbnQ2nh5Npx/8x4tf6wupUHzrHSHzwrIoi0jKtL/
         zJl8O/crOjOh6QSfF01k8B8MPVmuUazigPD78hAiLuThRRO64aUEGN7EXIYK6jWGIXL2
         /3TAQFZXN4nojH9BqF1GozkQpe68Eqy4mM1GvoyegFgNESjCSD+Cq9+YvNcfgrXCwnyV
         63+w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797451165; x=1798055965;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KTRm5fGT4omEPxEGkyFDXDcNPbTlfaVSamLoWdpZHlw=;
        b=o52XC3eoDBsUa/5ykdcz+K6ep5HDRwrgp08bQmkgDlglbLyi3lycH1Ym8+/evSzja5
         PU06xBT7cZqnD5Ga/r6dzSETVpC1yExhzfDE7YIn5GkfAkMKqb4jzu0j5eW4pZED7deC
         +qOqGhIr+AaoE84aOoYm8VsUlNiVJdriilbA2YwjFgaELaPbiuoKmb2o9bOiMgBYvQNc
         qu3uOHpx7bPq0U0oHfAI2c5Zj2YyvzSnOhVLt887JK8XU9k127ZUgv16rKa1niECo2Hu
         /+0U8vSDUjbFEs5ufnH7fTwMzVyD0hlIbwF8ifqY0a+AQb69/+cUp3W4RRikTcCK7Y94
         9d/Q==
X-Forwarded-Encrypted: i=1; AL+hErEW5Z9Fr1cBelZdSYfSrAQ0AsYlU6UkE3fx2giEu9LUTZKlrpl09+xY4qo1Ow1U65dPQdMh3ebyGHXv@vger.kernel.org
X-Gm-Message-State: AB4q+uGLaWJPgr3zQIu/ZQGZ11vCDTEO0oPxoenmxm9GMcjcxkCdipNr
	0w38A/DFrBajgiMySA2U8jlK8DdDtj1jFvyq+qEO/tdbX9B1auLIQGNUAmK1OjjpPIs=
X-Gm-Gg: AZFdTZf0BTWkq4eYn7zhfLbE0j4BFQvArdvDmWzegliv0k8ZP5Vj1GBSSrzbSu6gdYl
	7w6K/O8I3sEtuJesv9PQ0YCgzazasgL/cPxxfCtKM6zORdamFE6JHgunrOLhFE6GOHRCbbqGEdc
	7+3rMbySSXTVh+IWAS5KE2uQOhMjIhw/KbzaFMCv6a6p+7jGU4dOLNwASeHHyhSmJHigIFmdFm8
	RAH4zKEWYRwoEBKBTXOSzD6hF/UYUTq22hIhE8tGNEB5oPFHicfp90ItDfdS/ZYd6gEC7CgecUy
	2xTz0W7rzpkbooblEala0qh9dm8JLsIXMfhrc4qDvhQCBaYFDYknzNWPfJdFBNbPqBWYLYtlNJi
	3obLnH9Q+p9BxTF2RDbcGFgVtlP2a+AW5CaZGCNQwEmM08bX2p3mG8ozrowTjxU/7EMikVt5YVy
	mC11CJXV3r7GtQthyCaSvrlSAxq0gnhmMjmUx1Ln722Cu0/lrKlDTzPOXqznAujeJgKjds5u13c
	6VYufDW60AwFLHNerlvmyxMda+7SMnjplrFt4xPWD7f6BsmzA67U+hHTjD5Dvjyk0ukM0F3aE75
	se7SA+cAEjUW+USQsVvtdMHQ3/4Z2ulFnXGVqK5heeehbrVqSHeT1aR0P9BabPAWtF57RKVWVhK
	dNcxm2tdMnyvZapIQ7KWQzDrvGkbs5JKhLmME5xh+sKejM4+IXzdHe0ItSPTuLeqrNlRjWPYlPE
	Rxd1+GtoaRWlVmBJQ7CzoGgfpVWgs=
X-Received: by 2002:a05:600c:a08:b0:4bd:9711:25ca with SMTP id 5b1f17b1804b1-4bd97112749mr45775615e9.0.1797451165371;
        Wed, 16 Dec 2026 11:59:25 -0800 (PST)
Received: from iku.example.org ([2a00:23c8:254f:fd01:946:dcb7:a13:ef9c])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd9348ec0fsm32242835e9.3.2026.12.16.11.59.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 11:59:25 -0800 (PST)
From: Prabhakar <prabhakar.csengg@gmail.com>
X-Google-Original-From: Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
To: Geert Uytterhoeven <geert+renesas@glider.be>,
	Magnus Damm <magnus.damm@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>
Cc: linux-renesas-soc@vger.kernel.org,
	devicetree@vger.kernel.org,
	Prabhakar <prabhakar.csengg+renesas@gmail.com>,
	Biju Das <biju.das.jz@bp.renesas.com>,
	Fabrizio Castro <fabrizio.castro.jz@renesas.com>,
	Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>
Subject: [PATCH 0/2] arm64: dts: renesas: Enable Mali-C55 ISP on RZ/V2N SoC
Date: Wed, 16 Dec 2026 19:59:08 +0000
Message-ID: <20261216195910.3028043-1-prabhakar.mahadev-lad.rj@bp.renesas.com>
X-Mailer: git-send-email 2.56.1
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

From: Lad Prabhakar <prabhakar.mahadev-lad.rj@bp.renesas.com>

Hi all,

This patch series adds support for the Mali-C55 ISP on the RZ/V2N SoC and
enables the ISP and IVC blocks on the RZ/V2N EVK.

Test logs, https://gist.github.com/prabhakarlad/6328ff46ee624b8ed638664389df7141

Note, binding patch for IVC has been posted separately [0].
[0]: https://lore.kernel.org/all/20261216194727.3026064-1-prabhakar.mahadev-lad.rj@bp.renesas.com/

Cheers,
Prabhakar

Lad Prabhakar (2):
  arm64: dts: renesas: r9a09g056: Add IVC and ISP nodes
  arm64: dts: renesas: r9a09g056n48-rzv2n-evk: Add ISP and IVC nodes

 arch/arm64/boot/dts/renesas/r9a09g056.dtsi    | 47 +++++++++++++++++++
 .../dts/renesas/r9a09g056n48-rzv2n-evk.dts    |  8 ++++
 2 files changed, 55 insertions(+)

-- 
2.56.1

