Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798165216;
	b=wNR5fWkxySyLnbZ6rjBydCLctb1jJa+e9HB3NKOuOvhb199Kkzyqp5DHl+5SCZcOvGwZ
	 fFD0uLOHrIvnM72YtMM3Rru+qR+t5bnyAe/JgTKDZpiamrpxDwD7s3Fb2tF5oxQNhvuzB
	 ZskRvL6SUTv7U2z8HxSF3E7GBD0QQZ1PiDNv/f4XgPNmd3pEUXLLsTySV3m75f14rs8EG
	 NEfIYnUxI3q++8BVX3vzy1jYriPbkn7wEW5vekcpJE9PIqt9TWIy8i8ztJgHxFCsiSMpm
	 /5pVroMYGJmLEs5fwvPEGrCE56MVtp5QX1vmkbrNR9Qo7czHfB8uB9640vMBrOm61xA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798165216;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:Message-ID:From:To:Cc:Subject:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Content-Disposition;
	bh=++eiznmvzc5fB6e5GeLl061iJLyFq2nnV9zZq1ZJL9o=;
	b=sOH7mxBCTEWC2t+uNbcFuDM64NgzuKNMrAHSUZCN/tt1aSeRhBGNkyH+Yyb/eE/yX8mY
	 qqpmWXeGfIFode/KmJ0Ckg9InGkGNl6+uhe5td2qC4hWGqejVre7Nhh4M99lX34+p4SVx
	 XFbAkvYnBDJj4Q/yM5jBIwFUSkgoLnWuWmY+bwvQX1+dnrBnvLeeaaM8vT6pPw+KZJT0P
	 /MK6UPEcnafa+BCJl5XlnQAgJoSMyui5bxV2wpjx3rH7PmW8Wne3NAe48gMK6Otx9bRQ4
	 edlG2Y8Q7gY+XL+4AY60xwoQF+ul0V30dxNuevu1fz84nBskEpLGfn0SLmvJnRXkraw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NPE+iOvP;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 78268606A31A
	for <devicetree@vger.kernel.org>; Fri, 25 Dec 2026 02:20:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78268606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NPE+iOvP
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38a2a394335so4393568eec.1
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 18:20:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798165216; x=1798770016; darn=vger.kernel.org;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=++eiznmvzc5fB6e5GeLl061iJLyFq2nnV9zZq1ZJL9o=;
        b=NPE+iOvPkn19Txg16YTn1ARrUJtF1vYm1ra8ujlws82t0EpJ2ECu2pjS2RcUDlXRBR
         iYrPJ2ypBJ6KqhRel4hsUelwfNJx1zMVdvYfeHuakQesydUZqTmETDi0kgiCwCpRnnwI
         VgFc1UjBFaDAA8pXMzl2w9NJ8uNL3a/PoJaQ3snK9UqSMrDhXjyjHcLwRBSZB0pRfKoL
         y8+WmkD1q+pf1xJV89SPMyqsQ9+8fUyzt2xQOnuqZ84UGcfvajx8deAopPDU4yaMA/L2
         kJaIiV13tQZKH6jE4AR7OuXx2TMDTXRiwu5OyG8F6Z6BfzGXM4ZFRclbBgoL/VTzw9Vd
         nF6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798165216; x=1798770016;
        h=content-disposition:content-transfer-encoding:content-type
         :mime-version:references:in-reply-to:subject:cc:to:from:message-id
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=++eiznmvzc5fB6e5GeLl061iJLyFq2nnV9zZq1ZJL9o=;
        b=S8jVjaCdfRlj0QaNHaAW4mdkMt71B8EQH4fW1GSgpfMCj2LKU6kv1qkgQ02HNJpQBK
         +5oDOk2SB2uIy40nf2L0O9SXfNzXJrNZHOGqxk5GVRikoK38gLzoVShiU+3BcdFSpOdQ
         Xl2XxVZ2HKZr0ZMd5nAcAVe6mkNYlFfYeMVmR7G68tYYVtER24KxR10b8l4hik0m+hDV
         YDb3yDJKJD1SgxbjXqxr68QdCInmi/UiCDRWmiuG7BVdJ8GkJ5+SWC7Wwi+HYLrfkPml
         4CrxmL6lVDc5RXaohHlCsk1vKTH36IUJ7OUV32pRI/qC6D81QMp3UYPngAmRKYB9noCd
         J1Kg==
X-Forwarded-Encrypted: i=1; AL+hErF6c4D/zUyqBqoa8UMnWuYXupKhz1HSGdOnv3tq6OIJepYOPDHWU85yiqyPcmXWOeikooOltDRdyn9z@vger.kernel.org
X-Gm-Message-State: AB4q+uHunwmJYTJAx0gEBNrPIoZ6ncnLOIkjvVayq+3oGGB2oErT+J6u
	Qy0HwlyKz7gULkjvBTpcNduA0yDjB6FQ0v1pRLWuC8qxjxt3gEvSsOv/
X-Gm-Gg: AZFdTZeb4QqpZL0vyP7GgFab9IV9gC1h1UT8IKoxZEfaC3E26CKiUd+ay69EdbMCr7z
	wmKqFyU8DzSc4YYXwCA5U6fI9MPylSU5TzezRTqpHxT/aN9C/iFPAmeBddJ0R3oKj2cipMdPTXx
	sdhmsNWE2h02eirppcysbVgl4PtVwCfKiz9KF2fpfMt3mAHKuvUc2VdQrz2a4ug4LNoumH/AVxk
	rDNi8MCssT3o71N9a9vtwkOknPHieK03LIEszmnjEJ4yHnLSrcZsxTJwaEpYCKthFKQKyrJVbw1
	28vua/UNFw30FQqRP6pDX7nFuZf54gpZjUGUq7PClEZ8A569b9GoK6uzaOF1ca1mcBbqj596pfh
	xOY2S+PNL3OGLzWa/POKbgpVCoQLN5fIrpDB/tf8r5WR5Xk3AXNOjNWHEhp5WHNi1VCkRPrmK77
	mUCNz2XuJzZnNNk0sVzx477NsNWLud1AaQ4dydm5gJffFYFJFK4Gxqs99eTUAFs8qfADgvBUMBg
	TJCPtR/oIuJVf3Z5/gMSoaF2EfVnh63j6CY5ZiHeY7u5NFNuifUgr3/sUzDrIU2y4bKh+yrXrm3
	KYeMN3swT+bw7TW/B2hnNNBwt4GOlN00g9ewPsSx6d7AUFUE6ljLAe2P8ZiVmKRvAgpSMOBUS30
	F6gBya4xOQT76tQ==
X-Received: by 2002:a05:7300:578b:b0:38a:8823:f54b with SMTP id 5a478bee46e88-38b277d112fmr14673526eec.30.1798165215484;
        Thu, 24 Dec 2026 18:20:15 -0800 (PST)
Received: from localhost ([2a00:79e0:2ebe:8:7dbd:9648:a47:5f94])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm62433701c88.11.2026.12.24.18.20.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 18:20:14 -0800 (PST)
Date: Thu, 24 Dec 2026 18:20:14 -0800
Message-ID: <a756e6e6795591a589584304dfa8ba9f@gmail.com>
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	Bjorn Andersson <andersson@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	linux-kernel@vger.kernel.org,
	Abel Vesa <abelvesa@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	linux-arm-msm@vger.kernel.org,
	phone-devel@vger.kernel.org,
	Rob Herring <robh@kernel.org>,
	Guido Günther <agx@sigxcpu.org>
Subject: Re: [PATCH RFC 0/3] Input - Tap to wake for FT5452
In-Reply-To: <3e1eeb64-5db2-4c68-afdc-1c4992a08124@ixit.cz>
References: <20261104-ft5x06-double-tap-v1-0-5a1bd80449cc@ixit.cz> <3e1eeb64-5db2-4c68-afdc-1c4992a08124@ixit.cz>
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

Hi David,

On Fri, Dec 04, 2026 at 11:12:08AM +0100, David Heidelberg wrote:
> On 04/11/2026 13:54, David Heidelberg via B4 Relay wrote:
> > Sending RFC just to validate if this would be the correct approach to
> > implementing the tap toi wake functionality
> > 
> > I've tested this patch, it does wake up the phone.
> > The second assessment is let device shell to react to double-tap input
> > device when phone is only in screen-off mode, thus the second input
> > device to bind to (when touchscreen is in the runtime sleep).
>
> Hello Dmitry,
>
> would you like implementation tap to wake like this or should I figure out 
> something else, or do you have a better approach on your mind?
>
> Your decision early would help, as for full testing is better when compositors 
> can handle this scenario with two input devices (when screen is off, but 
> touchscreen is not suspended yet and need to show unlock screen after double 
> tap, for example).

Sorry for the late reply. I think we should keep these two problems
separate instead of adding a second gesture input device and overloading
close(). When the screen is off while the AP is awake, the AP can
already recognize double-tap or other gestures from normal touch input
and decide what to do.

For waking from system suspend, we do not need to synthesize KEY_WAKEUP,
which also fails if the wake IRQ tries to read gesture registers before
the I2C bus resumes. Standard PM wakeup signaling via
/sys/class/wakeup/, like ChromeOS powerd uses, lets userspace decide
whether that wakeup source should turn the display on or keep it off.

What we do need is a way to tell the controller which gestures should
wake the system when device_may_wakeup() is enabled. If DT maintainers
are OK with describing this in DTS (similar to wakeup-event-action
in gpio-keys), a flat property in touchscreen.yaml such as
"wakeup-gestures" parsed via device_property_*() is cleaner than
event-* child nodes with linux,code and works for ACPI too. Otherwise we
can expose it via sysfs for userspace to configure. When unset,
edt-ft5x06 keeps its current wake-on-any-touch behavior.

Thanks.

-- 
Dmitry
