Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798254661;
	b=u2SpFAbSLHDeKdwyIHXLlycLEMrnjfFregGlzzYvL8AWmMEneN0vsLtpN6X34bfwIgBG
	 7Non9XlXUmxinX0SZWeL+OBCg958cWymWk3VmUV/PJ08W1N1cQLJlAinkD3wS46cTzdql
	 yqzauaz3TsJkaGgAuXdktESJvdUAg+IYCp/iATzlmQnNJeawz03Vkf+wzjHXucU+UI+4G
	 vP6UF350iWOYIycsOb1EQrs3/3UuSJf0vu6LobZojUEDvXHf9ZxjgZVtn6aXR8+xUiyYX
	 vO9kmggc3BVsUPY3IOQgqMOn20kr2glgXQUkK/A47Wbb75DKA5yuzIWODXLo+Fzy3YQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798254661;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=a1dKfd6dipR3OtisxV4ZWrovfdQlKfFzsEDwqzRDZik=;
	b=nYS0+BdmCB5idiv6ePmBUivP8I3K26Yk2jtthG3fFFzxX3sZcXFbEKFb/JB5oANNt+nK
	 7aIj/GuH+r3QPt+u1YTy1NFOv/gvV29MY+SPCYc203fyL6q3IjaFIqV8cSbpJaH8G7AMR
	 zTlkjiCQZ5/FGtwAScWCCpRpjT9fcag8pXTzyqprzM4ZllUZ1SzT/UaMHnHtOTni69BCJ
	 BU9qAJDhSOzxIp5d9u4aSMjo5g5tWjiTNrrorShSdTmKudX3ebhEsxbzwBurGBGVVO1TD
	 Hf88Czaz8shcUJb23FnYbfPA8+e7O3CetGMpiM384kQCReCAyf6QmgTH5yo3ydQLQEQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="wFz9v/x3";
	arc=none smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18987606A31F
	for <devicetree@vger.kernel.org>; Sat, 26 Dec 2026 03:11:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18987606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wFz9v/x3
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38431138772so4623764eec.1
        for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 19:11:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798254660; x=1798859460; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=a1dKfd6dipR3OtisxV4ZWrovfdQlKfFzsEDwqzRDZik=;
        b=wFz9v/x35OvB0W8/rJV7ev9IYKWlG5ng3dbtNZloIldcSk2Eb9U2us1P3fJigaqFjK
         5aClc7sWe9s8qkEAw4a2R9/fciX4SxqZfpJl4eGOre0M7A/WJBLVOL3lNVVPoFSILR/w
         S3+KN4lyP5fgzz8UxVJQ3ByaZHJ7lJOlKfIfD7/KnrQOjDHJ0+POnKCPq19EdPpKloZC
         XTb5g7uUT2nIzsy9NVpxqCepLOvUZMJCgnNFE890aPCdiUTVsXf536/pl39kktVBYi2a
         PXpJ/wq6DsRVorh5J/HhNlrN8lzP2wpjzs429WTFw6Te6Pvnn4Nl/OOBL2qwZh5AXqLc
         /iaQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798254660; x=1798859460;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=a1dKfd6dipR3OtisxV4ZWrovfdQlKfFzsEDwqzRDZik=;
        b=A57u8ZWME8otSMJQU7wmQEUk7LmIljtR75+Rlil0FmAc3NESo3cdKZAK8tBj9TL7A5
         GiHsc3PQ3KM0Lj0xU93FwGCjCuDuOYNiFQZ60mRoLD9YkGLMNEXYVHSUb+Kh7HGxArxs
         HWaLUS1WHSIX9EM5Txt/IiDaCV1iXsWX49zjeUUsvo+O0ZqxLX6izwEajYjm5Occojh6
         NDCr/SG6dwxi7jloAmZTlCCrb7woc6QVA3kvl6oqRg6GWPPy1VWvHgk8mWKvBQwx4Pr7
         SWTVV/3Em5aYe4xYreiIDND8ddNOZKQO8WS15/ssQNh7RN1UmlLugeb6QXOqbTANlRck
         f5nw==
X-Forwarded-Encrypted: i=1; AL+hErEaRR5px8y9bh5CVekEpTP/LmTE5k8kIAI/QEPCxGQR2R7eToiaw9icMlAAarMkRI3QRRkUzU3EGO9z@vger.kernel.org
X-Gm-Message-State: AB4q+uEFFDYMkKx/iEYI89/Nif59qmWEoE9k7qFf72lSRB5KC/XPiykI
	64c4+ilitgswXihUoxiozfZDIKSCCtwrFrjpqs/VhU+GICDmBKzWMZD3
X-Gm-Gg: AZFdTZfVtsKgm9oj3x48ernLlCpqC4raHO4/vPV5VQW+9rcZZxSanukyqgO4Wid6Wg5
	z9ma9Bbtg9w54d5Lix4tU9eicP22qCJkNGnuKBYppzSnbhlwbcmt5pKM45bP9l9FBGwi6PS4gGj
	1gV5nX7pDE0cNCE8hgXPoPACZG4VNUEqO86AM5+RF5QTLYjgl6yQnXy1pwy3FHbs63UhXaexCWu
	83x+1mtg5DjtVfhv+7Ob+EGKRa5PBjuVrYGgFsZmHgluq6ifaaN4X7nSH1sZFUFwfI9M09rJjDa
	sOsxQ6JgNEEAdczyICo18GegCV9UUjRP9fS+kf+ryJBY7UWLYO7Ua8vvhQ77g5f5CyYPpeeQ6xT
	b/LMqIuqLV50oSnBVWI/ICwulCV5wf3+l8X+Yja0E3Ldi/TmEJ4Gx9noxdFd4Q1o+IZBCnf9+x/
	N2m5UxgKfI6vF+2V/7kRB8qg3eCHdqm4/I0cdCVbeIO4ZglqfyVviJyZp3aKIshzR8KzG9/HVuS
	JWBjZHcVKYd/Q9IMDDd/JItbVcsS+VMPpSAfj9qerKKFHK5EvQa0TkDO0/PNQ4grCggV5jC9MMR
	aZHsuGKxx59kTPivYbTlmbN0LftCjHCCe/uEGm93iAkXw0iiwImI8fyR8V7naXh/QNiMTalay70
	LhKzsZnvHXQAYHw==
X-Received: by 2002:a05:7300:6d06:b0:38d:a31:3aac with SMTP id 5a478bee46e88-38d0a313ec9mr16624217eec.11.1798254660000;
        Fri, 25 Dec 2026 19:11:00 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:9448:3a1:219d:d761])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d3eff0d06sm986504eec.17.2026.12.25.19.10.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 19:10:59 -0800 (PST)
Date: Fri, 25 Dec 2026 19:10:58 -0800
Message-ID: <66682413626cd834d69617b488533fc8@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Kendall Willis <k-willis@ti.com>
Cc: Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	francesco@dolcini.it,
	msp@baylibre.com,
	s-kochidanadu@ti.com,
	a-kaur@ti.com,
	s-tripathi1@ti.com,
	vishalm@ti.com,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v5 0/2] Input: gpio-keys - support wakeup pinctrl state
In-Reply-To: <20261117-upstream-gpio-wakeup-v5-0-0e10aa2f7c1e@ti.com>
References: <20261117-upstream-gpio-wakeup-v5-0-0e10aa2f7c1e@ti.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

Hi Kendall,

On Tue, Nov 17, 2026 at 02:37:25PM -0600, Kendall Willis wrote:
> Add 'wakeup' pinctrl state to support separate pin wakeup
> configurations for GPIO. Upon suspend the 'wakeup' pinctrl state is
> chosen if it exists. On resume the 'default' pinctrl state is selected.
> The 'wakeup' pinctrl state allows wakeup from low-power states if a
> specific pin configuration is needed.
>
> On TI K3 AM62 family of devices, the GPIO controller is turned off in
> suspend to RAM states, so no interrupt can be received by the
> controller. This prevents system wakeup from low-power states.
> Alternatively, the pins can wakeup the system if a wakeup flag is set on
> the pin by using pinctrl.
>
> A corresponding device tree patch using the 'wakeup' pinctrl state can
> be found under "arm64: dts: ti: k3-am62l3-evm: add wakeup-source for GPIO
> button" [1].
>
> Tested GPIO wakeup from suspend on AM62L EVM and AM62P EVM.
>
> [1] https://lore.kernel.org/all/20260912-upstream-gpio-wakeup-dts-v1-1-2057d76c63aa@ti.com/
>
> Signed-off-by: Kendall Willis <k-willis@ti.com>

In patch 2 I moved pinctrl_pm_select_default_state() after the button
loops in gpio_keys_enable_wakeup() and gpio_keys_disable_wakeup(), so
that teardown mirrors suspend.

Applied the series, thank you.

-- 
Dmitry
