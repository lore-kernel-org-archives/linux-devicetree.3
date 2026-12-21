Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797893467;
	b=pF9IQcruCQSBwaXKFItXH64xJf66JnQxm+YxxbvL+ohkH/XHyB1Xu06Gk+J5HGhCsMmI
	 430rGuj3+L+J/EBroD8wDFh5+ml3KPZHDIoAto5q0Kgz2pYefjvVV6n+/dkc3lFpsYCBA
	 hn4XHmXhjcF6Xp8fSxRxqS/wRx9zO2rRbQ5tihMfkYuhBzBz8uWVknGGGSEE8MeJXsWlM
	 jvhnngKrHAUZmzbHh+NexzhmM224POMEycNuNThz/svvM1toY7fcRxcUX1dGA6RHFDFF6
	 yDXXjE7OexWnNdq1iYnA5osIGw3fRThUGStX22ybJaTjcGH3MOnMwvmwp9NYO7/Rs3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797893467;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Subject:From:To:
	 Cc:In-Reply-To:References:Date:Message-Id:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=06wDtgl8KkqF5m1q2qsASLXq8eU8P3WyyU2rtzYxFSw=;
	b=A2V6jPi89YlApYcexxz63LV1D2YybGVk0WAYftVSKn6BzwLbFfb/OwScbeivHM3LZsuY
	 hFFIv/734M3mC8TFUH5hUEf78Fr53DucKrP3N36yQBXbI9Mc/XTT2YFSvLp1HSeypw3Wr
	 eQmITC7ctDi9+zNVHTe1HzZyTWO1nvvLJ4gX6ROPvNL9lUwMIBvk0XF5t0/UDOkdk5NpB
	 VhmT5VXUkQX9ztpAGPL1BpZG2ggxTZtNLbTz/ntpDd7xDjzKATs0fS4ilVo4VDIS0YCgT
	 YvQv0E6EnT9uUrX0gsv6H9ZDNr5W0ZOD44+qi9Qk0t3ai6QOYzwK15cNYs0H+CsfY6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=9elements.com;
	spf=pass smtp.mailfrom=9elements.com;
	dkim=pass header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=FtnUzviu;
	arc=none smtp.remote-ip=209.85.221.53
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com [209.85.221.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D19AA606A31A
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 22:51:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D19AA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=9elements.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=9elements.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=9elements.com header.i=@9elements.com header.a=rsa-sha256 header.s=google header.b=FtnUzviu
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-4eff2ca98bdso76766f8f.2
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 14:51:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=9elements.com; s=google; t=1797893465; x=1798498265; darn=vger.kernel.org;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=06wDtgl8KkqF5m1q2qsASLXq8eU8P3WyyU2rtzYxFSw=;
        b=FtnUzviuOOLfN89SPqyOVJfnZaTjlzl3GbJtJ+OIblv/aLJOoJI2YC/+YQ47d5s08x
         TOZ4M88Rrw4LhG8YfM56MYxbhqbGhUQ6AYtwTCc76ICfd5bY11Oqm3bNmhNG0Y3NE8fS
         /Q8ZvbOsxPFFG2xGwmOl+IdXaZU0i46UeG8OVQ1EZ/YUtrNoC4CF4mBxrvEGHvSQs87e
         /8JI28J8/l3XZ/yFSffK7BtJQpnaVqELRVDN01iL5HeOX5jcb+XN/F8k8QQbJt7Y61La
         tYVOML8aS4IARq4y+iICjTcQZ2HJi3OcIaSe6/cAGFxSYKVkpEWztEXVFQDQYNA0h0cC
         8XtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797893465; x=1798498265;
        h=message-id:date:references:in-reply-to:cc:to:from:subject
         :content-transfer-encoding:content-type:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=06wDtgl8KkqF5m1q2qsASLXq8eU8P3WyyU2rtzYxFSw=;
        b=fPy8GPw98dw5zBBPOmWH0rZDuFRO3x7GEmAl6P+Ay7ewHRYj78+dgoh0Py8ur0RJM3
         owTfxh8fwHMOdp41EPay19BdiW4J0KmMpyRy8sZq11mxy7tVkEj39eXmTKae8eoWuo//
         Yo2Hv5GjRAL3BWpguIvfDfTSaJqzpLner8WcssmheTcFcjwAJF3+ibl02byQMZHFH4xM
         95juiThUkT5XTPS6vMCwe+Wlg1bpHfFDBKQWjdlD+iSzKauTUy4Wzf1LtFqmd/Q0f5W0
         BPlGgUDc2stKYJN2Gn+L7P7+jm5S4l4cBTgOlyzLegZVx+sqvmi/6UgUAUIJs8mmqS4y
         4d1w==
X-Forwarded-Encrypted: i=1; AL+hErHph6XoCIPoSZaB5tgeQF+bw9l0BGZKkvBumcHD+GgYrTIMpHUmn2vgh6d+KfG6797CmiK2mTKmCXWb@vger.kernel.org
X-Gm-Message-State: AB4q+uHwI82s1eXdtFRqMfTIrAHOaSeuVk1ePZu0zw25Oa59MapNyl9T
	ZqkbVEjO/Y13FjJnxUlmX25+PPX+df5QFomhWGlPDjrUBOS4jmCfu+HKDdy2JGTs2hc=
X-Gm-Gg: AZFdTZfnvOxvUzkSDtjxwTmeERd/LfCVh+kgxo/fO7EXoKLg6Oj02PhYqBloG0YDAKP
	FP1zfiRwOkqtR6yNG92bj3Rls0scUPdXuOKnN8dHdF8rHUSd9TM6hOm6YEzUMEHOh6rf3oJbuUb
	gjrcaRqrE0VFVyoKwggiis6CXDhOTRX+NNGUDfjx/fHWdhcaOtR/x8yXDKfvTPjThVHFBt+2MkY
	j1g1r0sOrIDHujLWBgfPH8VhG5yFH0FLTQH0vmNGlZ7lUasvkBQFSFYaKtFVoteTe31ZrHNv7KD
	KThB1IBmQyuiiaglhJudYj7N3iFfYUWhkyjDR8zAT2qywAo0oc27GYtMMiNDhXyVVzJN5D+S5xt
	g42g/YDxdna5LfWW2nGBy6VGYC/pFRvNL5cyPq6plBLMuzuAQ+tZVCBMxTkRKXgtVqNLQCN0YZO
	R5m3NFB/fEASmjAh2QwNt7MRd/ye4yucT3KPZQK+KQjmjWqXUuAN1LT4E4Ge3Egyy8Fn+2bT+bv
	UC/+5OBeDO5Fa2mTIQK1rGLw4Ji0r2h4QmFNs7Z4VVoPriTduSndfx9bWVeOkpnUJ2Hd2wJOf7C
	tQf3vrHFVYqRhI3124ZoM6agacm0FlXOBuD8bKxOR5reBbTnQ7hME9XceVfOdvDF0zb6
X-Received: by 2002:a05:6000:310d:b0:4ef:9836:2795 with SMTP id ffacd0b85a97d-4f008068964mr199398f8f.14.1797893465021;
        Mon, 21 Dec 2026 14:51:05 -0800 (PST)
Received: from white-mocha.local ([2a01:599:840:8f3d:afac:ae99:bc64:4585])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4efc12e8f12sm12087928f8f.37.2026.12.21.14.51.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 14:51:04 -0800 (PST)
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
Subject: Re: [PATCH 1/3] ARM: dts: aspeed: jncrp: Add front panel LEDs
From: Tan Siewert <tan.siewert@9elements.com>
To: Dawid Glazik <dawid.glazik@linux.intel.com>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Joel Stanley <joel@jms.id.au>, 
 Andrew Jeffery <andrew@codeconstruct.com.au>, devicetree@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-aspeed@lists.ozlabs.org, 
 linux-kernel@vger.kernel.org, maciej.lawniczak@intel.com, 
 Tan Siewert <tan.siewert@9elements.com>
In-Reply-To: <609bd8e1fb9a6d07fa8e20363652ecdd61600598.1797890769.git.dawid.glazik@linux.intel.com>
References: <cover.1797890769.git.dawid.glazik@linux.intel.com>
 <609bd8e1fb9a6d07fa8e20363652ecdd61600598.1797890769.git.dawid.glazik@linux.intel.com>
Date: Mon, 21 Dec 2026 23:50:53 +0100
Message-Id: <179789345360.504257.6516785981573255544.b4-review@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797893455; l=305;
 i=tan.siewert@9elements.com; s=20260527; h=from:subject:message-id;
 bh=CcgQ198ITU1FIduUMVREt0VEQATyfuXOa9T+HCJxtH0=;
 b=oPY5pr0LYXo/sf6HYmmkgl+uJzonOId4ePDNw8dysxAzmDIYYA8Yt+rsEHAi4UfwRUmBdQ6pR
 z4k5aWqB0DmAfpDe2iCvvipddb7WTplAm3S5nby1iXFOGQFgspqtGaM
X-Developer-Key: i=tan.siewert@9elements.com; a=ed25519;
 pk=ORQd/zQf+LsAvJGXP1CjQwVO6t6iEOGq/eGUsmRVTG4=

On Mon, 21 Dec 2026 23:09:26 +0100, Dawid Glazik <dawid.glazik@linux.intel.com> wrote:
> Describe the identify and the green and amber status LEDs on the front
> panel, driven by active-low BMC GPIOs.

Acked-by: Tan Siewert <tan.siewert@9elements.com>

-- 
Tan Siewert <tan.siewert@9elements.com>
