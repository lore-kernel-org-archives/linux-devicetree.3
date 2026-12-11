Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796987359;
	b=nLi7x0EakhtB5VdigN+ZQ3C7ejtwi7hMd6lMX3cIZzsuZt6fNIZwAu37cbvOtccScqyb
	 3ieutIda7YCSP+7mw11Bk/3Kfp03Hb/VXZpHcHw4e+tsdgzDsm838XaWyLFWIelh8vrpJ
	 F5oLlzjvo66oWQDps5mETtUs7qJQc3+6N9h/bpfZS4oxCVoTt44YUM0v/NN2sKHZlrodf
	 ggqiSAqWc374+m9IaWSRkWjVrO96uSEEIt9crDwt61SH9WNjdGkVZQiSaTGtnFaL93ifQ
	 CCdMgHCxugv7T/jRZB4FcC/xfI2UwQuKkBE3So7KejJYDJGwgh8T3PP0Em144il0ajw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796987359;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=o5vijGZPEYbaec1PLaecbr5wEXYav/C2VMrbx+dsiPo=;
	b=SdblQnuh0WtEBb42/n+0a1AgffdHKo1NfIR85e5IfJvi9AzKiDyNtlBgRhnw/eemG3d6
	 Jzwdw86m6O0Ch64O2JnXhcMR/E+wj1UeCHqBxHYm6Sm8ziXy1IwL4f4GSDgF9DrcOnXiA
	 RT1Zm12sUufAFg4VKMR+Pl70xO6CynseHZfGvyfvWFlOXbOek6AsRNH8ECisatNcNFKkq
	 cuCYJ16nIhX9vonL59jPU0C4ZxYd6xNPQKwfEqgB7oZ8OgU6pbatZIwyzXZELlJJZn4ui
	 s52kgn581mjjoLiwQb4VRfu+11FqoXGoUoh7rLNI/FWHEJhx+z+lWCTsGpp3FtDWJnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PmsF6sa7;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53BA3606A31D
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 11:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53BA3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PmsF6sa7
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-3874cf36e63so1121030eec.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 03:09:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796987358; x=1797592158; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=o5vijGZPEYbaec1PLaecbr5wEXYav/C2VMrbx+dsiPo=;
        b=PmsF6sa7ksI/x1l/1I5fbrOaeYgeCwm5bgp040Yqc0l4LnGUZf38to5AAQvF8zYCMh
         D6r5G0WP/tPkAi2rYM+lI3BPAJibxHpV7CtFdgUQ8ZxObsbtVEQ5m+dcxj+ee1jpz60b
         VPVCdG3vjKei+cBQ0C/NO4rGki8Va1s4RVzCXCPQMOwq5c9gTjz/Tg+ka3bAfbOzZxTJ
         e+B7Gz3lxDN1bAGc6fM9bo0IfIdz3RrwhyeQXC7TVmUU2tTH6tCCiRj4ktC0LulS7dEC
         TfLHhjn2Xj+uP+vB328qoKCBujexyUv2f9+M98Si0bIqC0NukcFpMHR35JIbVqveX/9z
         GRJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796987358; x=1797592158;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=o5vijGZPEYbaec1PLaecbr5wEXYav/C2VMrbx+dsiPo=;
        b=hCZnASaWzIRaT57hqbYAYE3H57uV3fU9DL7TdERqrdAcRpQouAOMQNr/ZwDXjmSSiz
         vDFXb9kF3XwhtFbQ0VdHgZFn9FWuAIhRR0QV32ncoFJDwmF/UU7PQ0C0LFWnfYv8AaGM
         5J3sNwpw3B2lKhmuYrCRoCeH1SP5+HU2/ac+DKlHhJVsEYKc1SkQ5gjrG9IQ7XEw15kJ
         SYX1eNbdhLSXq/1na5SR3gJxriQJLSmaQMfvRY7pWSGyOE46uAytuzpFRTidpEGhEUZc
         G5JEPtU+/m1VmRfgHjgVBiMYrbNqRrMmdi3A/4xv/MH3+EwjfXtfZoBXwbITsvRzfETM
         tIsQ==
X-Forwarded-Encrypted: i=1; AL+hErGf3W5Ufr4fkwrVptUEHcEeHagSbM66G/epN6xPf+dt9FZKPcrwEwtzDu4DDQHSBMni9hhN7gvmo/b8@vger.kernel.org
X-Gm-Message-State: AB4q+uHxD/PFzXy7weKoekaI7siCyGzCnsghMyeqfDZZnCa17X38NgtY
	u1IaOn0eVdHAGR2vWX+TI0GN5BEYRHqIRjcqcNgiUCAXEvm6FJQcQhR9
X-Gm-Gg: AZFdTZf4o/9NEyCUF/4jOsC6dIlJqhpNuYVgKPtdrsXEvB0/K23yNsun4j76Vk/DkJX
	s21cWd/pdf1PTYQlmgubDD+oBwQNE0CpQwhUcrMkxTcXiLkFK1U8KwmQ4Bmkkp4rU3PQaa3muME
	JDM6H6Si3RQnIWmko8r7hDjONZ0v5OA3Oqte8zqP5J28sAR/+0hgGjXBJO0VIGv3kdWjEYfDjh3
	NW1O6AJalkKGv9ixl+/OJ2hjoLv4w4vdTfI6TRd3vUbVj6+5av2Km3KOcGWj+Kfsjpb8NcfKz82
	7il9IY8pAKQV4POtW/mEXN4G15Oi5aEau7Vxdgjl6lMVByeqAdwNeOcauSNsiaDRGLHhLhiDmux
	RaAk9TKt2ftowemfNnqWpCfkHHarZbwBcVYBWLz+nAFW0qMN5vU7mOzsaVeDP6BQe0iIKGb71fT
	tZM0oVxd6ZO62yNuLNwR+pRaGg1WAaaLCpNF2swb92zThw4qoQu/Pb1EuUWy4im7fM54Aqbt3sv
	1/xkH7OMGp0EguevHicQFS/ngzUIhX1x8yfL9rVaJnkG/+wvRmbW+XYGN2hrgyPIRGE69lRhiyF
	dDxepOPfEeNBYemmbSppic8J+I2FJjp5txWIwv8nKRe5LpPY+NUdk3Zr2+WmsaEI6hbkaA7QaVy
	4yKRfltcJk8ofi/u4+TitvQ+R+Y6ogw6XEjly3m2Vqjx+YGda
X-Received: by 2002:a05:7300:6ca8:b0:380:f112:3cc9 with SMTP id 5a478bee46e88-389e36aeff1mr1924423eec.38.1796987358272;
        Fri, 11 Dec 2026 03:09:18 -0800 (PST)
Received: from localhost.localdomain ([2804:1b2:aa43:7765:2ed2:6e68:e959:a3ff])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e773cf8dsm4784494eec.4.2026.12.11.03.09.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 03:09:17 -0800 (PST)
From: Vinicius Pedrosa <vinicius.eduardo.pedrosa@gmail.com>
To: Alastair D'Silva <alastair@d-silva.org>
Cc: Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Alan Stern <stern@rowland.harvard.edu>,
	Chen-Yu Tsai <wens@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	Maxime Ripard <mripard@kernel.org>,
	Andre Przywara <andre.przywara@arm.com>,
	Daniel Golle <daniel@makrotopia.org>,
	Enzo Adriano <enzo.adriano.code@gmail.com>,
	linux-phy@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-sunxi@lists.linux.dev,
	linux-usb@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 5/9] arm64: dts: allwinner: sun60i-a733: Add USB 2.0 host nodes
Date: Fri, 11 Dec 2026 08:09:02 -0300
Message-ID: <20261211110903.39412-1-vinicius.eduardo.pedrosa@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <e742e4760755db9c321051f55e5f40b90699c7ef.camel@d-silva.org>
References: <20261130011623.3475209-1-alastair@d-silva.org> <20261130011623.3475209-6-alastair@d-silva.org> <20261210111542.31781-1-vinicius.eduardo.pedrosa@gmail.com> <e742e4760755db9c321051f55e5f40b90699c7ef.camel@d-silva.org>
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

Hi Alastair,

On Fri, Dec 11, 2026 at 09:17:38PM +1100, Alastair D'Silva wrote:
> Thanks, I have rebased v3 onto your v4 PHY series and kept the
> standalone "allwinner,sun60i-a733-usb-phy" compatible with the three
> clocks.

Thanks for the rebase, and sorry for the noise. I was testing
against Enzo's v3, which still used three interrupt cells.
Good to know v7 passes without warnings.

Thanks,
Vinicius
