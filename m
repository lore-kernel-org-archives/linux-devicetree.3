Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796052126;
	b=gtGf0w7OOrLRnznuqoRk7+x4e0hTvun0EAjd/ptdYe6XDvOTIIQNunJ4IcNTJZw3F1qf
	 G5FQAE46kb9aLmPl8JGRjSKeK39YLq6pyW+GF1Ulpn3g44t5Qh8Rp2Ot/8Mjos/U9SZAd
	 HXqQnYTTxkERvgTWQr9EvLGRvVSe3xLQac1Zabo4RDCJCGYB0gAtSgB9IFFuRt6AbFPuF
	 V410FUL3WGsxO7L80tTf5tv7WNw7zk2blYCTs4W+jYtpktQhwx89lJtwcnkY6ZZXtGy4N
	 ivOKF4R9K0ZxbaFiS5u0oOuHYKg7gJNvUNQ4Qgi99Bn9Fj0gSEM8iXdl/2renw2tJHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796052126;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=GXrX4Pjlyn7d9Hwm9BeDEwYvxTzmp9qXRVS7qs1m0ec=;
	b=BbhMBwIjEg1Hj3vxuEUHQgPaz++SoqxVjVRpiABFtWS+xkBa6dYoulsw4AGIdG/PZ4TW
	 VIOiZFNaHrY5WlwD8ECaXDWCdQEIEIWps511d/eNiHBQRM1X0T7kx4u9SaQJouU0KGw/O
	 tg0x8K0kS9Vn9pZ45EkrdFdtw+8QK3ewZp9Hkw7steEzTxr8s5kU0ASPjMcOvnzwh6FVO
	 WqNJYtm61Nm5ajPJqjSWkIYAbzxGD4zKXdWmmNeBZVgRoRycXuGF0UOC05mPABMuckDvB
	 IKEja/9rCX4ny2K6qlOA8MkmV8kwmatVRVge2ERrXCMM/zYGy2zJNYR+Ak7j7FUDZnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hx47CPH8;
	arc=none smtp.remote-ip=209.85.167.42
Received: from mail-lf1-f42.google.com (mail-lf1-f42.google.com [209.85.167.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BCA3606A6AC
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 15:22:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BCA3606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hx47CPH8
Received: by mail-lf1-f42.google.com with SMTP id 2adb3069b0e04-5c1b8120565so6731047e87.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 07:22:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796052124; x=1796656924; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GXrX4Pjlyn7d9Hwm9BeDEwYvxTzmp9qXRVS7qs1m0ec=;
        b=hx47CPH8tywz+i2N6ucZRLDlORkzFGXUNgrYh38xafnUP5gpc5sJc+v6zlS0rM59vF
         9EU7zyUd9P1rxDGtPUE8K/SWfKRdefYZchwtH7BXqDvEtwIGFlDWaJllkoLeo2M83o2p
         plPawixPfssxWpSw6hbr8cgP7AjwWdqALGIT17V9+WI1LQF9rxWeSbEMOtvpajM4vYvp
         dn93ylW3lL6BBcJotfMiGLUMyOIWERTHbPL/ePgvZwjJ71ljsoxwqm1Q0jR9GBBOqhKG
         7WfJKDmHkzleML70sVzme/Nf5YC/Pez5rr9c7p05i7kiKPT2s9SPCVXy1e2s1n3z2H41
         HTOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796052124; x=1796656924;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GXrX4Pjlyn7d9Hwm9BeDEwYvxTzmp9qXRVS7qs1m0ec=;
        b=xtRdL3g0PWsC9RBJWztmBBdm3+58v60IEBF0WYl4AjmJVKmoDYffl1DqNkMTHohQuK
         ur8MqrvpvKehlue5FtHXOZCCrXu52ImBQEWLt2J33ZxahiUYV5UVR7WIieZNKGMnmy2D
         IDnQpwCp+bd+/Ve8Der0z11CXwVLdJfgEuQUsIYY8wW5VjQTEVZLntcvIdlAjoEJ7w3o
         6gKCZWvnqegQcrb58jUksfH846JJGsFyFmaH8SZDHr7GdrR9ITqVccwAKrPRMGlCYdun
         ilCXUuizrAveiNpFF8pW8CtrXo1OZdBKFj1i85jF6Xpl4Ty9QN0yEblu1JlyM03rkDgn
         jXdg==
X-Forwarded-Encrypted: i=1; AL+hErGY++O5kO3HWxVxDnJOg3mtgKx4fFbzQVkjhxVcHBI/rL0/oUTV+78sSZW1YWgnttwNJDTZHifMM77P@vger.kernel.org
X-Gm-Message-State: APuU4Z/d8Gpn4Hrh4uZ+8g1SxPWgciIJR5zTYvBALVSu3eiaT364jslJ
	iWQ4GMc+2uqaqRQiKNiwvCkjvCjfBuukxiWY7m3Ln31AA2XqycQ+DwK6
X-Gm-Gg: AZFdTZfsI1H0Aq3p2gYPwlxZTN1JZH4z1Mig/dVNtexBYiwhy7SCOZyfSp5qPnQSEbd
	IWa+avSb2roK2vk92ORCGdDb9pRICDMwN4Duh3NpHEiAAM4AXNCtEQ1qXC3krUjMODbj2iVRGGN
	8do8krSEP6DN0m+L0PYGFIU1Px8MZ9DnZ18Va0hU0EQqooyK6fUMWjA+cWbk0Sb+udGNNruDEBU
	I1IKGDXsjLxbQyi2wNLLL2ebhucktTWDJ6gMKhp9/KdKXEHzP3cpCFCRAC/h4dWrJgD+Wv3AgQK
	fgy55OPH1faPZG/eF/W4EWaDMa6t3b8QMyZ9Pktbk6eXjg9HmupfK37Yen2PFiOQvsbJLbDwrIj
	wX2qfNNiPhKNQ0Hht31he7/1bKRjxYLXHv8x1x1lAGuPRGYYZNZuWljaOQGZvuaSltH/6YZ0L/S
	y2i8CNtK0eZ5a277lhXKSqH9ApWPhnBpc33gSbI3rQwtjDPfwA9EEA8lObn7kum37hykDLREZSV
	7Pf8vuvbwmncZJz9DodJB8dytGgHIT25snAEKmUYcQzaHYypG8Pdqv/FJ/Y8BS4ZF9FHQJv55K3
	9/mZi9s0LBV7y7+RhW35CIbzjVAkC2J4kegx5lqIW5ihvbU2wRPV6ln+M22P1FKwM1bTpbrEnyE
	4azG6Bpo1Gn2xLHC6qHAcwD9ZNQxJG3G3Jx6Va+FdOBcRfjvbP/2dOSpYop8RvHQWTKfx2+kMXR
	PusEinpMRSPT/LuTGiWrg8MwQjYRJQu0abnXow48dhJAtpAsHXwg2w
X-Received: by 2002:a05:6512:31c8:b0:5c3:3ec5:8edf with SMTP id 2adb3069b0e04-5c33ec5910dmr4202843e87.56.1796052123758;
        Mon, 30 Nov 2026 07:22:03 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c1bcff86c4sm8221636e87.22.2026.11.30.07.22.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 07:22:03 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Lee Jones <lee@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>,
	Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
	Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
	Casey Connolly <casey@connolly.tech>,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v8 8/9] arm64: dts: qcom: pm660: Add haptics node
Date: Mon, 30 Nov 2026 17:21:57 +0200
Message-ID: <20261130152157.1120287-2-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130-qcom-pmi8998-haptics-v8-8-a64ecd72d3bb@ixit.cz>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz> <20261130-qcom-pmi8998-haptics-v8-8-a64ecd72d3bb@ixit.cz>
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

On Mon, 30 Nov 2026 01:13:55 +0100, David Heidelberg wrote:
> Add the haptics module of the PM660 PMIC at 0xc000 on USID 1. It stays
> disabled until a board configures its actuator.

Works with this node enabled on a Lenovo S5 Pro (ERM motor).

Tested-by: Andrey Derkach <gabin278@gmail.com> # on PM660 (Lenovo S5 Pro, ERM)
