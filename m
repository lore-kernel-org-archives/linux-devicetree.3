Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797782858;
	b=rQJh/QeAoba5mngV5uM9T9E4XW74eDvpYTkNJIdkqPtvgEAv5DhjJKbq4ifw+iw+dX6j
	 Xnw1BdIyBYwyu/6cmxbMwEgvG+TMUmlT1EdBDaB75ZMhJpDEDvtBd15zNAups3bwfBoDb
	 a3c7Oct1kg1RZzXxr8QFHKu+xnKreC80e20QSHZ5AvffOZd3dgNjQ7WvmtJj/wlNKfJUR
	 HZlS0T6TbcIqYvrHNwUxvvtNqOIpkGG18K+RCajsD5I3XH+x5V2V83VkoXcsM0787Mfos
	 +Kw84rVj/B3/W8LjOGL0ZFThBLxpiKxQhl2AvkHvG6RPj0oFEsKnqfZePYBQ9r04c9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797782858;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=YvfXX5XG6VG3rYy20QH2TumAZvqKQFyrjU4wut7mvvY=;
	b=o2P/+hyNNe2u6Gk/BfXcZceclK/tmwsw0xZ+owh6PNoSQKNnnFE20POiuv3Qv09cpdwA
	 YQhVKfxVuqRSrkFSNOU0f+3XboL+0U1RHGOOuDO3DWIAwIm4aniM03SPdEdQZ2MJHtTIq
	 tt+ohqM891DQaIxHLSAfZDoaEVAEpkcoYyEeDLATI4Xpou6cJZF24DZjTvgvgZ0d5zWZB
	 IcwxBZE7wQE3qkg7XrXx03q12D3mmWOl/+R5I3WsZSnWTJeoHcOn/jcRLJY/hponZECG3
	 Kvs3fMlO3ElXaDJ17EYuKB3I9tuRtmp8YXx5eIda8FKDeFWiMBC7fZM3sI+fqVfx+yA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sQHExIke;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46105606A325
	for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 16:07:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 46105606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sQHExIke
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bd8910d8f6so3818425e9.3
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 08:07:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797782857; x=1798387657; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YvfXX5XG6VG3rYy20QH2TumAZvqKQFyrjU4wut7mvvY=;
        b=sQHExIkefIr/8AONFcSNLjAIyBsREO1ax+V2VAbBFA0L5HAtHJqTHppEsJyTw3XQYk
         0l33EhI2CeH83lOnljOrqhMkOvgm2dZAnAJcVL+5HCA+9NJ9kfgxqvjx1dHvGDd4vsWd
         ANMjQekHY0pKLPI/1MgA7dMygKy3xdKP3xaDJbD5pBbv5GDSXBmJL6l0NyupklnHphLl
         twxPL1mXCWMimokUb1+XVHN/wAFbsC4Vr8ixAt5T3QQQiRFOUGMrsO94dK9J8B5OM0b9
         XSc6N/1eIZx5dRM/ui96L73NqxMx+wOybs3lKe/K8XwDD8Vc0bgAtPZe4VpTb8PG7S/A
         U+uA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797782857; x=1798387657;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YvfXX5XG6VG3rYy20QH2TumAZvqKQFyrjU4wut7mvvY=;
        b=anVg24gmqj+IBL9zr/Cy1X677DXIg4j8v3HojU92pV93zDjduzsJbqx3kiiTLOed4d
         5B/rE+nIIFJY5Dk8TFZdQHCV7WMjfn5bYCxIdkKSX1k1jS2Xq0LXO1hSq7sDU4FeqwWx
         Zp0S9aKbsKftMlt+hDXrXsotNqBz5sWR15H9TDSHrgekuFLnSPh8DmSNHmq0j7Lzh4Gv
         1we0OIqvN0OY64xsCbrBwvETFKFnZDli9F+bkeeP8pteJiFTKdxwrm9CfPf9dwx2GQUA
         aWgfoXYJXYlhnprpEFJrY0R7plt6bVTl+89zTszHG9eXJRjyvx3XSRBijZJZBZ+LGZX3
         npBQ==
X-Forwarded-Encrypted: i=1; AL+hErFJvTvg4+R5gtsmiEdUb2tuEVXdiYgdNJ94Z1j6FMm2BXzSqvWdZ4mVjpQojc+fUUMjP1qJjpSomcRi@vger.kernel.org
X-Gm-Message-State: AB4q+uHTrU4q5cigl/10u4N9xUjUyPpHaT4ie68KaPDtfcXruuIrBPQV
	9AG/ukatxlqJ/OasU/vun+ysiD8Ze4VGLDa4XU9E/ORo/F3F3ONiVYTv
X-Gm-Gg: AZFdTZeKeadXvDDY91RMoYDfctIPkdcdj174GjbUk3NZHpo9wKp0Ho1o4rfjTV+RHid
	VSc3JmhMVXyNQOp03rpzWmYNtqxcyhQtWYKhbVQ5y/B+sAGje7OkIq1DfOrxQe3DYA+65IQre/j
	U4q9y1uH7zd5P2nH1OGoiOHImGsGxbJ7tWYEGbUb/HFodkIn5tNjdmIQvhyoy2MTQO3hf/+kq4W
	3R6ykrcXDS3Q+23dSAqe4MCEqkkgI7ZPHpSVE64L7ZECGJfp0d0HeuxSip3b4/tpkJ+2ZZsEVf8
	/BU+qLwI5jSyFOwnh0IWElJIwLBQSoCUuau9uFOh6kH7vnsJXPApbUC6VvhQVVpQCGVn53E5dVN
	RrULuw7VCKQDiD+t1Z3HviwdpXvrv+sGtA6aiMJa4aSrMO3rBwnXtAxs8re6LqRHHz0W3Q73wku
	QB2l++zhxNjKQ4yku0yyw9oKAaeQPotb+JLyWJ/0nbxSRuavK2lq3belro3wGvJMlVBarN3ZQow
	+hOSCp4mWWWz6NZzbhKJjtAS+iB4Rzx2dtKRW5jOrHwx5kUjC2TmuJ3ql1KnqVtiyrT0QvtWkz9
	qzK+W1cEBmyn5v/vvUXsYgsud+ZWzd3N0RIjrNwVQaJJ1RrljZG9j8q4WFmWr1uw/w5P+a2uUI2
	q52o/+3RMRqf3LNG38mLBwYAwiBuyQhU0A0M=
X-Received: by 2002:a05:600c:4e92:b0:4bd:9efd:c3a4 with SMTP id 5b1f17b1804b1-4bdb247b66dmr78282285e9.0.1797782856506;
        Sun, 20 Dec 2026 08:07:36 -0800 (PST)
Received: from ?IPV6:2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3? ([2a02:2f04:a001:5e00:f306:cb5a:d9d2:5de3])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eee0f45f82sm12590361f8f.15.2026.12.20.08.07.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sun, 20 Dec 2026 08:07:35 -0800 (PST)
Message-ID: <4b0ebbbd-7417-41f7-bc83-cdfd227b5da2@gmail.com>
Date: Sun, 20 Dec 2026 18:07:33 +0200
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 0/2] pinctrl: qcom: Add Camano TLMM support
To: Aditya Choudhury <mail@inferno0230.in>,
 Konrad Dybcio <konradybcio@kernel.org>, Bartosz Golaszewski
 <brgl@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-gpio@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261218-camano-pinctrl-v4-0-11a73b40a6b7@inferno0230.in>
Content-Language: en-US
From: Andrei-Lucian Bogza <andreilucianbogza@gmail.com>
In-Reply-To: <20261218-camano-pinctrl-v4-0-11a73b40a6b7@inferno0230.in>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Tested on a Motorola Edge 50 Pro (SM7550): camano-tlmm probes and the
phone boots to userspace from UFS with it. I did not exercise individual
pin functions.

Tested-by: Andrei-Lucian Bogza <andreilucianbogza@gmail.com> # Motorola Edge 50 Pro
