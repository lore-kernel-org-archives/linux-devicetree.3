Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797391763;
	b=dItsn7FvcHjKHnbzMs9Wmz1XplxjDhNqjxcQziH96ytxXyanBCDYE266FRtsdFI89lgH
	 UQj8VdfjbMW5qvqrXWkusB4tf6ixc1YJWOwf5Pr2tDKoGdmYN6y1isxt3CgwwPLzTEQAR
	 9w/XLmrOPdM5anp8AOF0QgQYIk5rnUt4DZFRLrcBly4AWsxhSy/1rIbfAPGEGGsxq4R+t
	 8tElTM6udki0tKxoMM99c1hzJ6T2QaTPKYOLR9jGNm0RrcMwlmKLa6g9FoQqOXhU5SKiZ
	 frOn0E0geh+zUQ+siOX/hI/9LHKlv7yfukn/vopI6Tzw6ljQtojSRDpoST2JN3DWNJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797391763;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=ZoZtJkMv1DmJcRBmwY6XQxUeOt5KbybuSK1gSxMk3Mo=;
	b=HZkeA4u1Nz/XN1S+PiI9gfoIvR6aVRoBPoj+1kdyVaz9Hk99j+K91lGclz+6YDJXoBwC
	 eg94zoMCcKB8yyRN30Q/cRpRnGR2j7vIHrRQZNNNVvwYctvOV2kzy3Uo16r6k4vYN5GDb
	 SUOiTqjSLFtXk9XEsO/9+6cDusvjcdgfgCzJac7YCfdXfClufcdxHC28O+kFrSF91egTw
	 4GkoOIg8397HaqD+26GFYpqUZ4ysY3LOirqNJNo03gkXT9TazCTd2UJST8SUVyT7wKA7+
	 7U2Zyyo2VxsJ/ztPfdIAl0I3Fhz7bk9aYClfHo56iLZZ3667AJCN9g3YAEZqoLS78sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iFXNo6Kg;
	arc=none smtp.remote-ip=209.85.210.47
Received: from mail-ot1-f47.google.com (mail-ot1-f47.google.com [209.85.210.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC1D5606A69D
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:29:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC1D5606A69D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iFXNo6Kg
Received: by mail-ot1-f47.google.com with SMTP id 46e09a7af769-8652e4a214bso1226002a34.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 19:29:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797391762; x=1797996562; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZoZtJkMv1DmJcRBmwY6XQxUeOt5KbybuSK1gSxMk3Mo=;
        b=iFXNo6Kgo9Ga4v8r03/lLCdkwWajFnhDXvoJhI5MbnK5wfe2GgkuLWclMkHXwv4akG
         NkegXRQE48/GIZYhFLBaKhZJP6P2curEh3xECY10Hx2JshHliIQfWOSUEJk4WnbawvAC
         k0K2SQWotOoRdlUKcYXCFQJp/fWmPVODKBokLHlmk2ghTk9dMoXYyPlCStWe5EXy+sJc
         RxwKCczLUePwDtPh2DddG7wH99L8I0BocAkEzXafivkiqzjAQvrvVGnqZnTCDeSfXBHG
         LndoveTEuTuUUKwGsxDKInIlxEQWHQ/MAjSh7IYcizfKgCwIuxFGxj8WqDLEvsmsJtao
         pGFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797391762; x=1797996562;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ZoZtJkMv1DmJcRBmwY6XQxUeOt5KbybuSK1gSxMk3Mo=;
        b=CYQa1k/65oaULQxzn7GkHqHKb4y2kwnLxAFDmySGiZ9pCYLj0aymZjdCzcthA42Azp
         BUdfnCe9toMldIwzGPx1JkvHqvJCTKNEW1htO1PsE2eFxLNdNR9hPM/rmyqDPrFORTOQ
         T+/fvFQPpJYIIkinO/swGQpBd+b4t3BABOmXiy0/U3rai7+MNXa3q0Z3h3j1VMVnvl+G
         aai2RPRcSvj7Dufl3VBgdWNAGwi3o0k8qssNj+MczmBGLn/xr8byPbKZ8JXOd+wqpoBB
         C//1JIJLAZ+OgeSD3KMGXprowfAVwmCGAwwjLzDpLqwFO9YEwB11m4/GYBcqvqQnHZu+
         foGw==
X-Forwarded-Encrypted: i=1; AL+hErE+nktuF6kLV/lhjF53aD1YFcCyYC/nhqUOjRzmxdGqTO85ybarj/RkNO8jmF9jw6oH3ZeEyrKhLnWS@vger.kernel.org
X-Gm-Message-State: AB4q+uGaGDMeGznH41frmbxEniEa15V3cae6Ed/+tdJL0I5VSjQHRJkD
	Cx4qZl6WYaU+6296ZzMC6FsfYAWDxNiZFbdPwzYjtEILma+R3Dm8HCer
X-Gm-Gg: AZFdTZdA9a0V92VqO0Lc7F8kSVEHtltKwsixSXCFgKnOjDqlWi0tapKA0tSHPajcaPH
	BTcnl9moMDK3mrcyPakZzJcnyAZM/nxCNAgqclzoYNsbctOqX30THL/pSXb1BzVWrD4neXlY2KP
	jfLMTkLaPsZ5LVPqau2fGs+zx4y0tqvN3GYqrDavAYF8bhTq+F8Klyv5xwYIfrnqbCEj0dJ/Zmi
	/WZ43g3bBxsuIW283jvQgkxCQM7HIzRRhpR2ArnSxV0ps+CFXAhEclcQPbcBzSrl/LiYNWNFS3r
	DhyNAD/2NQjyLbVK3XaG6odS05X99322oMlBdf5dIf+kXG62DZSFCcILO1cfsm/bw5Ue/YBE8As
	TIYGnus3GUGTauXCroMhR29x7LBT4jCvDJFza+I5j2SgCDf1xvJiI1rGbmlqDLbPRtuK2gno1Oe
	YqVhBDqhIcuBbzsXr44PhlGrMangEn3Eu5JI4KiBBzv6q50JI/RlUbU4mYAEDvsGznLHrY4W2n5
	g1KGZFzJVPKqb2ur8nElmSa26WbaEkg+AakhIO/YTPv+D6ZrATOpJfYYRhtH833sbyFjUnWLNZr
	b8/rqW8ZI7PqMhNTstGVn8asTGNJ4iQfJGl0ZL0qZpWL+4uD9bcahr0vAV+y3unxPpIEPLBe1is
	TH+ZDk2XpUq4s4Bhf6UVQwwGaab7Ni0OUdmF/AaqTHSKf4kBnb3CYtQBXKEuPJAQMfXGkfw5BGt
	MrNnYBzm38PqiKZqwaVFUaKAGppEQ5EUqx0W4GJwkcdnqvfyg9DGf1RAXROZpALF73TLzfvv54I
	JA=
X-Received: by 2002:a05:6830:a8b:b0:866:14ff:2619 with SMTP id 46e09a7af769-8661d618b97mr465283a34.17.1797391761834;
        Tue, 15 Dec 2026 19:29:21 -0800 (PST)
Received: from [127.0.1.1] (174-29-20-82.hlrn.qwest.net. [174.29.20.82])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-865961e02a5sm4039854a34.23.2026.12.15.19.29.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 19:29:21 -0800 (PST)
From: James Hilliard <james.hilliard1@gmail.com>
Date: Tue, 15 Dec 2026 20:29:10 -0700
Subject: [PATCH v14 13/13] serial: 8250_dw: configure RX trigger thresholds
 for Octeon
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
Message-Id: <20261215-submit-h616-uart-fifo-v1-v14-13-5236b215cfdb@gmail.com>
References: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
In-Reply-To: <20261215-submit-h616-uart-fifo-v1-v14-0-5236b215cfdb@gmail.com>
To: Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
 =?utf-8?q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
 Jiri Slaby <jirislaby@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Chen-Yu Tsai <wens@kernel.org>, 
 Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Samuel Holland <samuel@sholland.org>, 
 Benjamin Larsson <benjamin.larsson@genexis.eu>, 
 Christian Marangi <ansuelsmth@gmail.com>
Cc: Crescent Hsieh <crescentcy.hsieh@moxa.com>, 
 linux-kernel@vger.kernel.org, linux-serial@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-sunxi@lists.linux.dev, James Hilliard <james.hilliard1@gmail.com>
X-Mailer: b4 0.17-dev

Octeon uses the DesignWare receive-trigger mapping with a 64-byte FIFO,
giving thresholds of 1, 16, 32 and 62 bytes. Its setup bypasses
dw8250_setup_port(), so it does not install the common trigger callbacks.
PORT_OCTEON also has no static trigger table, so rx_trig_bytes is not
exposed.

Supply the fixed depth from platform data when firmware has not provided
one and initialize the common trigger table before port registration.
This makes rx_trig_bytes available while preserving the Octeon port type
and register accessors.

Firmware can supply a depth for which a trigger would be zero or too
large for the table. Keep accepting such ports as before and skip the
optional trigger controls rather than failing UART registration.

Select DMA before filling in the default depth, as before when the 8250
core supplied that default during registration. Thus the new trigger
setup preserves which ports attach DMA and their existing burst sizes.

Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
---
 drivers/tty/serial/8250/8250_dw.c | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/drivers/tty/serial/8250/8250_dw.c b/drivers/tty/serial/8250/8250_dw.c
index 4937b87683cd..1c953b7520aa 100644
--- a/drivers/tty/serial/8250/8250_dw.c
+++ b/drivers/tty/serial/8250/8250_dw.c
@@ -737,6 +737,28 @@ static int dw8250_setup(struct uart_port *p)
 	return dw8250_setup_dma(p);
 }
 
+static int dw8250_octeon_setup(struct uart_port *p)
+{
+	struct dw8250_data *data = to_dw8250_data(p->private_data);
+	int ret;
+
+	/* Preserve DMA selection before supplying the fixed FIFO depth */
+	ret = dw8250_setup_dma(p);
+	if (ret)
+		return ret;
+
+	p->fifosize = p->fifosize ?: data->pdata->fifo_size;
+
+	/* Keep the port usable even if its firmware depth precludes rx_trig_bytes. */
+	ret = dw8250_setup_rxtrig(p);
+	if (ret == -EINVAL) {
+		dev_warn(p->dev, "Skipping RX triggers for FIFO size %u\n", p->fifosize);
+		return 0;
+	}
+
+	return ret;
+}
+
 static int dw8250_sunxi_setup(struct uart_port *p)
 {
 	struct dw8250_data *data = to_dw8250_data(p->private_data);
@@ -1017,8 +1039,9 @@ static const struct dw8250_platform_data dw8250_a523_data = {
 
 static const struct dw8250_platform_data dw8250_octeon_3860_data = {
 	.usr_reg = OCTEON_UART_USR,
+	.fifo_size = 64,
 	.quirks = DW_UART_QUIRK_OCTEON,
-	.setup = dw8250_setup_dma,
+	.setup = dw8250_octeon_setup,
 };
 
 static const struct dw8250_platform_data dw8250_armada_38x_data = {

-- 
2.53.0

