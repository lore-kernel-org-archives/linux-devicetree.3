Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797260803;
	b=LD5z1rUfkkaLOrfhbga0O9WC2nspTgMVDlAYN+JfYVxMx+XIs6IfkHEpw6UyMk3pf4oA
	 R3CIupwbpU9HFH3hfuhPcnX83kZtNqt98sF8EuYw6+c6UoI0j+4ZDI/3wK06/E20/Ihrg
	 4ffV6LPSY9iPD/P6IJGu5gHc13rRvWn8uHHoU0hn8ahENpQSWWVBtgH0Bc2+Mo14SdKpX
	 fekajTSBjeXcfJTidmTey8v8yHvHXh6HehZMF6jwEM/PR5TEYjmifUuBhYDeAnQnX4cAn
	 Nceh29YDH37by5oZk0NMhsk7i6G8DL+R7e+lWW194ZfFWm92AvB55qRBosOBPiHJF/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797260803;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=HjLOiwk0ie6M8+w2un3xIPklJSrSY1hfHtamDhfUqQk=;
	b=TbIpkzZdTHUk/WG8IZlT4V9cLUG2w0JPNaQb9bD1czx0MsC+tmqRyOl0IM8EZnGwaKLn
	 UmT8EBa9vuune6RFoA9T86RQv1KYfiOWsoHrjNfk8h0HhE+SXxHL4unZ3T86B+HWR2AQS
	 /p+crxfwE4cnpZU7V71CzuQhyx0XRamkzTh19p6oIz4fgkjap9Yj5jloP+qDdXBemQNgd
	 F7t1lt8FRjZYfvoEEW5tVzWWAAy5Ht3G9VIv1t1I4IwPbscLvOPOHDNySEXCcLqiYZBl7
	 ujhSjBuD8/MTtFT+k1LrbZCexovxUHxi7T8h1wHNxudak0JSVO/dCAzMSBLawyCj/XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLpJgjdx;
	arc=none smtp.remote-ip=209.85.208.169
Received: from mail-lj1-f169.google.com (mail-lj1-f169.google.com [209.85.208.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC5F6606A32C
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 15:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CC5F6606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gLpJgjdx
Received: by mail-lj1-f169.google.com with SMTP id 38308e7fff4ca-3b22635df33so34285881fa.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 07:06:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797260801; x=1797865601; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HjLOiwk0ie6M8+w2un3xIPklJSrSY1hfHtamDhfUqQk=;
        b=gLpJgjdxsa6UfFZdGLnBojJoyS9O1LuI1fEDzS/E3ujcZzPHcWjYTspmtqYvEa6Jka
         zmOMizgzgehXP3cS/W2sXTTVH1HkSG3brcqkO9cGlys++sUnb6RYZTq+PQwbQW0JJe/V
         jfeG8CIk6eTg1GJtD4BbbNlWRnUhow7TxaDCWY4S33AV7mAvqh3Nm1H72YLaySR+R1wN
         DJSNsZrE47kkeNYhyBDqmQ0iXCe5y2d5YF7TnBovwpak2700yGztL4hKk5RL7OiJn587
         QSOYYsN65LUk9ayiDexhog8eXRrdf2nTH9UCpx3hB4THrK+OM2r9N4fEyzHcnyGVjNGF
         0iDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797260801; x=1797865601;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HjLOiwk0ie6M8+w2un3xIPklJSrSY1hfHtamDhfUqQk=;
        b=U+NkRr3PJuatchP40LaaP8nhb5sifpE4C22nX7F689u1rrIVgk5OlTb9Q2PnLQunJc
         Q/e1Wu06jvoMWIqqoaGIUeE1rMV/EVamTllUvDH1JdkD2GkNnxAMjA9h4QzjsfakWsO2
         G2uVq+AqnCouY9Bw815XQVf3+O7tnYBBOggibIIUH+ukfBE7anUYrS8utBXN3gb8zDtG
         c0eQC7pU40F0XBcqttihB26/5PHHPtOEQp7uRIF2NzvmPhYP7OOi1b62Si8RBV5kIOVI
         EPLCqlfiL0346sl4ilPFCCGDfMRbm1hSiQeNPT9ZUCrRIQoGUlf7dW5epM50T3m9+8j8
         nG9g==
X-Forwarded-Encrypted: i=1; AL+hErHDU5/STrbPL4I0B4OJyOwAyAvMQeQuVsplhsEzVRx26mj5Tbsm9aTZFezjX3Jag2Mh6V+A5Jw7jiM9@vger.kernel.org
X-Gm-Message-State: AB4q+uExvZJ6lgGUU2aWhaxH8g0xnDNIgziZ2/RTZhjZvhCZzG1wbgZw
	KGrkKqadJEckDe0OyeAoAEfP53LbYpcs/bqNO0WJNAJyr58Safhwnn8q
X-Gm-Gg: AZFdTZf84S5VSQKz+WB/7SO5BKE3n9T3W6a77/QC4YFdV8bLM4SLfnItubR6/oAqmxy
	vo7eFitjrmYtJuF0IjZInJj88YnCpupQE7hZQXE7aigblFWcuZGROwnevSYApJsAwqlbthK5IX7
	C+mbRZc/ok5LjRXtUeWvJpYwsjqTVYFEIeV146IvO87APX4/2ZLPXmef2xCxHuZuO2I9wgaCyas
	ombnSuuAe3EGua26u7CnDv8F9aB1b+1wGW9Tc3ZqE+yAfulcsNIzB/pORVmbBR7Hmbkplme1Ufb
	enbKX+TX6g4X/MGpfz/Yur9bC+ezceIIzQSx/UtijjmeSdae8/+y7NUXlIPLYvxcRFGnH+Q9hd+
	wfIBiH1pD8P1rWQRNbT+Ebs3zb60eajYCxZN3A3ASIUpytRcZqTLxgpSu3Sr7qiyGKMQ18HyhcV
	D2+nTgPZSB/bBm8YoGKqIdrgGcDX2Tr1P8/WRZMT9nFQfhSAYg/j0MFxlHOxX3tvZHIQTf8rdSH
	z8pVL6DM0XWh9t8jWXgCozGh8J8xwy1X4yaOE6hupLw/G4x5SsEpE06I+qbmBWGKh+oHMPR6xEC
	V0D65nSLWr7DalKC3mlRMY+va5eoFnRmxbtmC/AJIS5nFffSCRMDpAx4nyqa1EK3lcU7hrHQou/
	UpEsxmhb+WkaulxQiFt5fcdLyyBPbKBtgkH/eVjvi7v9lGciBfjHcsGpLXCK1TYb2D9uFcGqDoS
	hK0v7SThjJND+O8c+C2BmyJpSsGwdqw6aVckFYYN4gWH+UtpDgT+gS
X-Received: by 2002:ac2:5691:0:b0:5c1:4beb:c7df with SMTP id 2adb3069b0e04-5c5160fbc05mr1736980e87.62.1797260800693;
        Mon, 14 Dec 2026 07:06:40 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c51af8a2efsm1429174e87.20.2026.12.14.07.06.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:06:40 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Alexey Minnekhanov <alexeymin@minlexx.ru>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	dri-devel@lists.freedesktop.org,
	devicetree@vger.kernel.org,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH 2/2] drm/panel: novatek-nt36672a: Add Tianma panel for Lenovo S5 Pro
Date: Mon, 14 Dec 2026 17:06:20 +0200
Message-ID: <20261214150620.107790-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <sashiko-outbox-268735@kernel.org>
References: <20261214143351.94173-1-gabin278@gmail.com> <20261214143351.94173-3-gabin278@gmail.com> <sashiko-outbox-268735@kernel.org>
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

On Mon, 14 Dec 2026 14:42:02 +0000, sashiko-bot@kernel.org wrote:
> Should mipi_dsi_dcs_exit_sleep_mode_multi() and the 70 ms delay come
> before mipi_dsi_dcs_set_display_on_multi()?

No, this order is the vendor's. The stock on-command for this panel
(qcom,mdss_dsi_nt36672a_tianma_fhd_video) ends with display on (0x29,
no delay) and then exit sleep (0x11, 70 ms), and the driver sends the
same. The panel works with it: it comes up on every boot, and the
picture was right after three screen off/on cycles.
panel-jdi-fhd-r63452.c uses the same order.

If there is a v2, I will add a comment saying the order comes from the
vendor sequence.
