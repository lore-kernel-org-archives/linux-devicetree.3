Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499508;
	b=oGzqptVZN5sVPkHq+lp3EHnim+90lZZY+DN/aHuBRsY6U+hxIRA5BeAn7H+m0l0i1+m+
	 jWES+POUIHQWZKMYUdH/0bB5z2HIhLHCBirm0Ui16m0aV07VstysY0q6ke6U7jhBSvGqs
	 M1VFI/CUb0ESuWLFNcXXlEpeSWxB5aFYM7RdRk6o2oJ/MggJl9G+fXBl8QvQErRVNPr6Z
	 Hy9T7x9DCmrafBRzS/EPUCi3VKXV/X1iN+ok9Wd15OVRDWD+Iv250uOT6Le5oBKIa9hXu
	 wUVB3uNDq4YFbEOfptNNc2qCgwYGOUjfaryQZ7MMTHeM1MbNRQy9SVqmNAaxb80SZdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mVCURronl2sNyeC3Wsi88efnOc42JiH3+z7L5HxkVa0=;
	b=bgVrAAWAe6iCugZquC/f5pmRCqqo0tS1nAih0YLD6EVO0KMalnGCEekhq8B3pirJrxfR
	 IchCvPPQ30bQ78W0bPPT4RCmWo7+RHTMpzrve7uds+kuXTMi5y/i1AhJD+YwakBqgXXbn
	 sY3nWFheDRnme4vuSLauv7UClhtmJ0Q2C2yKjsd31AIfHHIAISt3eRoP8xcysk+Zh2kQA
	 uunU6p0NJPvQ9o2CA+lHzKKAiHIFdphj5CUdqXzl9Yw6GakMHxoMX/T/Zq3vToJnn9v+z
	 cu/QGvWa/8nrrK31UlFqsHe3/8rVGW5buP7ti3W1u0TXXUeH3g5K+Myixag6oCaCgyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BKkHYHjG;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9ACC606A6AA
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 09:25:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C9ACC606A6AA
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BKkHYHjG
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bc1bb3e785so2393365e9.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 01:25:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797499506; x=1798104306; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mVCURronl2sNyeC3Wsi88efnOc42JiH3+z7L5HxkVa0=;
        b=BKkHYHjGGFGmdrj1r4sO1nVXBFtR/sJKY1RaN1i1mSdO75n7/38mHHPAVvmXayWo9t
         hjK49LfHiQO8AEsv2Tsy6f2RSsfMF+XBpvLtTc1gu3WStYgef9q6EJDJ4bbZEGIB5DDa
         EoXzfy+SI6Ndi8Pp45fVuU8tiZmNSeaPPOTkpQzpQOSWWHJ6S6jFUIq3UCiUORlxaCkb
         0UWIjKNzaCep3hnFuFN+dANuRHLnJaMoqgEi/cJNNA4/F/Ol1rBwm78F+zMtOGFmpWfs
         AFKgH+TZzUrh0yEDkyioHmdRz1eGoyTYqRLATtLgCOU4vXTKzgki0O9BHHBTCH4nDQFH
         FQDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797499506; x=1798104306;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mVCURronl2sNyeC3Wsi88efnOc42JiH3+z7L5HxkVa0=;
        b=Gf0PC23V+DW+a6S5Wq7NX0vLX/86bO4mjtzDogr8iim/pVkKn/YZMErNJcjCuFdu5x
         X00H71J9h5tAES85j3wUA6jQgXjo5qTkO/VP77sw+Covfu+OZpcH2U4gvXqAcu3eb62J
         Sd3CDelj9j6XbTU+QG6OFXOlOZxJDL3M0WxHY32QlrIbjlJQJVyH36vV4zEsSHLg8iSV
         K/dZg0Myi3+EQZU01Xoa43gj4nvlbLfq80bZjNC+VPaANgYS+wvGzcKOne+18x2rRtkw
         uW5NJpIv4F4Z8uVkcDBiy7yrnF49w4ZEHIoMGB7SHK3q5amAIwjLBhLuSL5KEeSqqm41
         JmZg==
X-Forwarded-Encrypted: i=1; AL+hErFb39+TFxZMkWBD+uIK9ym7igX5DfSSn8ym9Yfj1HBlAtcIudJ4yIhnbUOv8p+fQNH80gptjh3Eqyq4@vger.kernel.org
X-Gm-Message-State: AB4q+uFEcKHliaLZMlZDvebrQ3U3+xObu5nOVTil4ncBn1LzqZFwVaLY
	TjFSFMO9yZch8PoWPP3pus2j/voGG4eFOmcu+3aiob/X7vEZwl92LjMR
X-Gm-Gg: AZFdTZfRbSX6WxocmiouCnxkDDOE+iGf/dabk/qSWwJ3YbGc3Fd0HYeTZ043KPaFHmy
	lquvonjWmzXDlzUlucSjy4E5oc8naYmJoCjxHJQ7HHFZyKceSiCWwtNNWee7P8Vg4P9Jg1iCBqY
	pJgOaoS1giIbWP92lqdJBF1gxcwBgqv8TN3hR6IHem5y3Ny7CPzNFVpF/teWcl2/9STCNJC+6bM
	Ww3CVv/V4HH0Nf1omR9Ueh6DALhzAB24j8QOLZzs0jAvQ7TlkQEnqt7w7HmmdHkSsV2B1nzkaqe
	iQZOeCk07yyXYIbl6oGqXU3UMqhw2VqxAaWkyO11JmZyJ1m7zkEUyQNMgc6TWsPVntds8lEmPuL
	840EO6JQiXPqtVfutcM8fnxExHqYEnldBlwLAwRvN4HFb20T8d3TJn0khJxvJ6H3mTFRIyzIXIm
	kxgzfDMt/dMzCIn5w02ykOid7ylO5zQvKZGYTEOE2D6LvnQ+uinY1HtfJIO6ZzXjQkmXgViaS16
	AG85llPD+BFlT8GotY7RdolJlzMRx4Oy5tM8mvKkBy4dORPUVVraxihbgZBezOtJ/E5Wnce+Kvq
	eCxI0zarMnPVqNuK+13ryIM5UrOi/deTFc/pmhCsb61fxqYT1XSlqBAEkzpTw01Y7U2kYcf9
X-Received: by 2002:a05:600c:6749:b0:4bc:33bf:4a0 with SMTP id 5b1f17b1804b1-4bd9df4e1dcmr21719595e9.2.1797499506041;
        Thu, 17 Dec 2026 01:25:06 -0800 (PST)
Received: from angelo-Precision-7550 ([87.120.97.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd93488252sm100320425e9.3.2026.12.17.01.25.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 01:25:05 -0800 (PST)
From: Angelo Compagnucci <angelo.compagnucci@gmail.com>
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Chen-Yu Tsai <wens@kernel.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Jiri Slaby <jirislaby@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Samuel Holland <samuel@sholland.org>,
	=?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-serial@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-sunxi@lists.linux.dev,
	linux-arm-kernel@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	Angelo Compagnucci <angelo.compagnucci@gmail.com>
Subject: Re: [PATCH 3/3] riscv: dts: allwinner: d1s-t113: Add UART compatible
Date: Thu, 17 Dec 2026 10:25:03 +0100
Message-ID: <20261217092503.2199825-1-angelo.compagnucci@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CADvTj4ruU88c=v1ZCOmvLgGH1k0SVGFVddnoZRY+mZYqUpncXA@mail.gmail.com>
References: <20261217084023.1714215-1-angelo.compagnucci@gmail.com> <20261217084023.1714215-4-angelo.compagnucci@gmail.com> <CADvTj4ruU88c=v1ZCOmvLgGH1k0SVGFVddnoZRY+mZYqUpncXA@mail.gmail.com>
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

On Thu, Dec 17, 2026 at 10:03 AM James Hilliard
<james.hilliard1@gmail.com> wrote:
> This seems like it might overlap with what this series of mine does?:
> https://lore.kernel.org/all/20261215-submit-h616-uart-fifo-v1-v14-10-5236b215cfdb@gmail.com/T/

Yes, it does. Patch 2 gives the D1 a fixed configuration, like your
H616 patch, but without the RX trigger work.

The D1/T113 UARTs also have the FCC register at 0xf0. On a T113-S3 it
reads 64 on UART0 and 256 on UART1 to UART5, so the D1 could use your
A523 setup as it is, with only a new compatible.

Would you like to add the D1 to your series, or should I send it on top
of your series?
