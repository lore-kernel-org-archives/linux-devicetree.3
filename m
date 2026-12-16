Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440500;
	b=v7yRLgwKUypyDhkf48hHsjMgWP5RnZdzclZT7+698Qh7EF/AubuCYwFoUJMk7WzKZT+B
	 ytdmCl8ag35YUH94Bfty0/fOIML2u9EyYFNEqTjDfDo75rTB92q7wtp+Sv/da3nmV5Un2
	 sTZRiJn3HxS40xf9SzLMP3iluHcCbaTjLyHCpLLBZGJTdhD4WM/Y1Yky4/ty9YoU8MBwc
	 gFGGWnSquaN/Rx25Jgr4GfJudZeQ17xG/Z9oQME2pzzEQgWRbWNO4nLzJGQ+19zYup5gx
	 O1szHCcovK0kQ57HFYcQ3KJpuGrvmJV1ZnQuDX2k+wzqqTUg/S2isCD7d0F0H/vwm3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440500;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=TeZAIAo3nx1oOLfDmyEhpvVVddDhP53lljBbPUBqtgc=;
	b=JxVWuE8lKMUfng5fDX3Dxb2g2pfK3ZAArzOkcC5Wj099fq8m7sR6aZ157LxBwPtiF/DG
	 i9nCIL83qhfXe6iv/RD6ffi1OIwh1Iin4UVQtI4ffpVI23F/mAxgaGyp3IcGdQtgusfLO
	 PZrF+MNbTbp0ZTsPTgzUYLzZfnP6CFD23xJ+SiGBFNBWvxOMoPm4fmF8RqYleZvIJpKKh
	 i21KS8vX7rJeBPeBa3xYpO9bOi3+1s+Le1+Sihi7GRNlQUVd0XkA2nm1kr+jsY0cwBReP
	 dRx8dzbxmTmYuTXSTylN7WSnIBsadNVZ1Kcu+f0Qy9SXIWP4ZSDfneaw+l1ZoA2SDKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JZvl1z8k;
	arc=none smtp.remote-ip=209.85.215.176
Received: from mail-pg1-f176.google.com (mail-pg1-f176.google.com [209.85.215.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B59B4606A32C
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 17:01:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B59B4606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=JZvl1z8k
Received: by mail-pg1-f176.google.com with SMTP id 41be03b00d2f7-ce14e1622d4so950230a12.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 09:01:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797440499; x=1798045299; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=TeZAIAo3nx1oOLfDmyEhpvVVddDhP53lljBbPUBqtgc=;
        b=JZvl1z8kW2V2bOD4se95DIgiX7PtCEaE2ShKg/PNFQY7EzKCavvtvrRolwE6uqEDIs
         3ekD0ono+4sS6TdHvca3jj7ztHb31puWFM5xrc75Vz3kcQQtjysmhvjn5JDFUBlhcaTL
         XIc8yY7PBLBJSxv1hYPybNNDlDlT5QY3LOLF61HoV6ey2EWC/YPZ6aLnLVQuLqIwWkQ4
         8/FiE1ozbvRMkdnW0YR/743amhe0P1hD/Sl74pQFo/Wu+L7QRgGWQifpvSt0yKTIMggU
         ZDyf8uTIKQvHwpxkalqd1iLleH3W+8GHzxhLnPGg+oN5tTf4uu300yLvljo43cagMdOW
         xKSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440499; x=1798045299;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TeZAIAo3nx1oOLfDmyEhpvVVddDhP53lljBbPUBqtgc=;
        b=rOm6aL493CNDOWtmrT/ufNja864VF7oTdWGx+T8zuOnG3mZpwdzkIGQ/c7RjIR4OvW
         AJ9X2QUhevYKiHIy8d/6fwo0M1X3eDc5ATPJgcH7POJBv5z9B1O4agrv3Ws6LsExdKVz
         KKjJ86JaM1/1apZXjMqd/0E2jVNrH03gOoKl9YxZHU5oGIKiglJE9QbyLXLUQFElFtr2
         d8+N7yqiVzMvjwrX7H4rIrLx+dks8wxUa0Zve07rtnk43WkZhwmPupyXXewKa9GovEQH
         Sr0liC1zkTVLHAm2btmjncZl4/uZG8TH8HXlAF2jj4wvGApeTBOvhTBrCcXE3t3bZ4cq
         jCUw==
X-Forwarded-Encrypted: i=1; AL+hErH5Hpc2TxFCc4/c3o0asrMLXGOpxxoAKFPBueDrLVKMM9e3OUrN89Hfc/NRWNL3lQh51vExbl2jcxB/@vger.kernel.org
X-Gm-Message-State: AB4q+uEqkIIeJhpecQRVph41xHJekJvGsMhzZccWkFSzVhoxHJo+hnA1
	hGi9Dtzd5UtSJq/B9NYAF1M42+foHEuVwT12Pu3HZMORZEoORBR2ql1KC35AdrgR
X-Gm-Gg: AZFdTZcBiQHh4uiwhKPDfzIgBmGDt9qHGUSf6jsT3K4jl35petbVLunUa9+aFFu48w9
	m0RMR/Ra9weKcE+Bqjr3grf8sOnHk6D7eIvPxa2lSjwRwEshAadxNNY4jsofNOKRk1kwg/zjlox
	GmFvAgQfgSxSuV6Ldn69ITmTO2W5HEYN+IP8bHMt7R2INEbraMxD8BIVHlTXOU5DBI5HJVbieKe
	5ErrWDArD7APdofsPfh2Vdmx2S9wu4md2U2MtKRMkKXh03wCCxUDGwOFOgvY1qk1NThTsbCCJcE
	5em/iHJsH/QZghrtW8mKoVwA8iXVKvkmvGkxKQArnldAIStF+v4pbCH9HnMUfcnIG+/ze12biwe
	RX2aMw7fQH+f+pOPovpkLZizYLnGd4FHFRjosO/XHHW6oNjy4W+Y5PTbvzePOGa1Ag0qvoaBJJO
	1jThRByPXxDpjV0ACDCWP/KieFj+2Mk5qJATEhaRck5iGsfJcwCeBw6/XRL5cPPcs/+qBVHW3dE
	LWtWW+PdPSo8J0/nQoUf7ZSatcILMR+C/puQnvZfv8laggcPyuBe/SYpRT0WhCKqCgB8OetWT8o
	GiQTtN2aH3LSHP7adEJ9TzjPWX+n86a2gOrzUDRXFdG4FY4=
X-Received: by 2002:a17:90b:2252:b0:3b0:d35d:bb86 with SMTP id 98e67ed59e1d1-3b94c958c4cmr2430184a91.15.1797440497489;
        Wed, 16 Dec 2026 09:01:37 -0800 (PST)
Received: from duge-G3-3500 ([138.199.21.229])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934bbc445sm11263364a91.14.2026.12.16.09.01.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 09:01:37 -0800 (PST)
Date: Thu, 17 Dec 2026 01:01:17 +0800
From: Jiayu Du <duge1256@gmail.com>
To: Iker Pedrosa <ipedrosa@redhat.com>
Cc: daniel.lezcano@kernel.org, rafael@kernel.org, me@ziyao.cc, 
	linux-riscv@lists.infradead.org, robh@kernel.org, alex@ghiti.fr, lukasz.luba@arm.com, 
	dlan@kernel.org, rui.zhang@intel.com, devicetree@vger.kernel.org, 
	conor+dt@kernel.org, aou@eecs.berkeley.edu, srini@kernel.org, 
	linux-pm@vger.kernel.org, spacemit@lists.linux.dev, krzk+dt@kernel.org, 
	linux-kernel@vger.kernel.org, shuwei.wu@mailbox.org, palmer@dabbelt.com, 
	troy.mitchell@linux.spacemit.com, p.zabel@pengutronix.de, pjw@kernel.org, aurelien@aurel32.net
Subject: Re: [RFC PATCH 1/3] dt-bindings: thermal: Add SpacemiT K3
 temperature sensor
Message-ID: <7ingpfz6ervv3feiyuegkvnnsshkc6ralcmsnhll26nxgxvutn@cjirstucn4re>
References: <20261204142313.137015-1-duge1256@gmail.com>
 <20261204142313.137015-2-duge1256@gmail.com>
 <03623d72-1f56-4d32-b97b-23d0c8d2e2a5@redhat.com>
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
Content-Disposition: inline
In-Reply-To: <03623d72-1f56-4d32-b97b-23d0c8d2e2a5@redhat.com>

Hi Iker,

On Sun, Dec 13, 2026 at 06:50:08PM +0100, Iker Pedrosa wrote:
> On 4/12/26 15:23, Jiayu Du wrote:
> > +required:
> > +  - compatible
> > +  - reg
> > +  - clocks
> > +  - clock-names
> > +  - interrupts
> > +  - resets
> > +  - nvmem-cells
> > +  - nvmem-cell-names
> > +  - "#thermal-sensor-cells"
> 
> There is a bit of a mismatch across the series regarding interrupt
> handling: the binding marks "interrupts" as required and the dtsi wires
> up IRQ 61, yet the driver never requests an IRQ and the Kconfig help
> text explicitly notes that threshold interrupts are not supported.
> 
> Could you clarify the intended approach here? If hardware threshold
> interrupts are only planned for the future (or not going to be used),
> "interrupts" should probably be dropped from the required list or left
> as an optional property if the hardware line is genuinely present and
> you want to describe the hardware completely in the DT.

This series uses polling only, so the driver doesn't request an IRQ.
The DT binding guidelines recommend describing the interrupt even
in that case [1].

Since TSEN is wired to APLIC input 61 on K3 [2], I'd prefer to keep
"interrupts" required for this compatible.

[1] https://docs.kernel.org/devicetree/bindings/writing-bindings.html#overall-design
[2] https://github.com/spacemit-com/docs-chip/blob/3ea42a6af47f2595428e2870122829dc5e8fc856/en/key_stone/k3/k3_docs/k3_usermanual/07_interrupts.md#L82

Best regards,
Jiayu Du

> 
> -- 
> Best regards,
> Iker Pedrosa
