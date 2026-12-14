Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251569;
	b=DO8AWsoReuNpwdzW9E+n01EC/ihKCwM05WGiXpbHym6Iwxno7LqNfkJMOZwUTSQZg8cG
	 OjIxR8ZEPdqrWNcvC+xjNQIz1S+DlWCXzXAu0ThA+Ssmg+PZwjcVBowoDPcrj0XFtVGey
	 fVDDR4VgYxEACRwrqh7oEkg70DOPAfbzaKECZxpRH+ArtoxY4icyuog2iUbFqmfUT4SRm
	 imbNgZCOmtrGE3wJIJapCS8meoMzF3uip8xnqkvnwqMbJ8dU75qaFPxeLEs+WcStU8LQO
	 jYAzN3RouLKnDgSzkp4QTjOabDbRN5aTk9f74DrANI2aJFTcfFrFdCUTT13BrZ4yHSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251569;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CZ8u+0/+uTI5oAx+EzQX35T8aGTbH8WoV0umkGkvZuw=;
	b=0KfycgYiv/H/wpcqICqpDf39snAP8brEuaix+X378f6ooBVkoJxg2lpVQU5IP+jpkV0i
	 PO8WlaSkNisRV7E4I6QOpl9KDfyg4odLd6vs8PVYcrzDWjpSwZWW9C2T5XNLNlVbiW6yR
	 usPnvHbLMwNKEIRfFPSXCCrJMWsGQmX2a/FgBqc+Jj2S9cur0ADYib+QQsbxOFOH4oMbx
	 KrXFvqASPt/HevIhzsDNNFBl/RHofXSCuC93f4m4oNWDF7N+/QrIM/FHgqNh74eKs4ftF
	 A10Dn3MTXmDI5O3YJoEhkAcEsmo5W0h2bbxmbj83yB+upvFBnkQDRdRMMxP3CS8P3vQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rYvXJZgZ;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2E73606A68E
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 12:32:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2E73606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rYvXJZgZ
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-33fb4680717so8162903eec.1
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 04:32:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797251568; x=1797856368; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CZ8u+0/+uTI5oAx+EzQX35T8aGTbH8WoV0umkGkvZuw=;
        b=rYvXJZgZPJU20GIbjTbTqcFNPPWED6u0Gh7j00qoFhk/BX0IKZDrGN3vtJxLLuYkHT
         HLVyzYDa0q60+jRasn4PMw85Hryf/WbCpvZkWXAx8ZGTXVv4JukhKVBNXdVqOLL/ezLZ
         PA4O+Fyh9ft6jq0a4mO7HJirWpji+OUXqGDz4xd56JULMAllePgoyzM6FV5pf+47zSNK
         1l1oT5746WXl/AvaS5RI7JFo8ql6CAzo+jIlZKCeFJ44hsFNWpaQxVTJ4eAL1uwvbBpq
         +yIm0SkRBUTxv6lw2rrhraPGMHe+045kBGccmCucxvX6FzlfIzRNCHE6U1KmExn6Xsdk
         VesQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797251568; x=1797856368;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CZ8u+0/+uTI5oAx+EzQX35T8aGTbH8WoV0umkGkvZuw=;
        b=sGfmI61bopJ/asg/QNUcg2c0cl553DO+4apV1JxYTq0Oxasjp0iDUHFpxes9h1HoKj
         3twuuCi5mBC+Y2NtIzFHzueWJFvhxh+jocvnuCceflzssfde7wQl/KjQBWn5j0nxaMZ7
         lpu/Ccnw05OmoF+hJj4FifFgFmEpEeye+UKh+wTSQgttoNzoA3QtwINdjtuhQ/8mpxeE
         fQyuRdvcpdRDIGIXqgUiL5smI76hkJPOKuVomIC+/MqPStqb6wfKjZ0MqAoiTk+dxjSp
         dXbO9AQ9Ysq9zyIb3DjHyiR8ppPEZLaRPL2Izbrk3Tch01BW4SY/duRbsJnk2lnx8tiL
         6N+A==
X-Forwarded-Encrypted: i=1; AL+hErHA9uNOqQw+OQPFJtokGKJxdye0qbQ+6pQ1ZmGw7cHSYpOm9vbf82a7SAyNwZJXh5Xn1HyVid7e8dGl@vger.kernel.org
X-Gm-Message-State: AB4q+uHKHAMWj+5N80vtx2xxizsQza+4ZoN8KwTGsC7nkt3XcfTtRF92
	U/wSDhJvTvtnUEtz6OQCg3qx6FzrLAX44TulMSorpOWjKBLrxKTU2YMa
X-Gm-Gg: AZFdTZfRByTvMRJp/zwBXzu/mDL/1EFgX2US/Bn5ttyCCR8Wkb67TtoKK/yCVOpcBxv
	maQMwaHEZJREn8ad2A4rHGfRCt2/oev0FvnHGH59nTVqu4Q52CMOJSMJXsQsqwQv25mYOq/AxKF
	jDaC6j884oSro30c/1T0q514bUfMbDORcv+6QrALxzx8yggfrR+cXosYt9CevbmtreD28noVf2R
	OdLWeeDPRIdT+Iw/4lKRn+zKZ/kOEdtGg9AuEFB9M0/ZJiGvzDrChWwiYfSGWRC7C5mHRIyZE74
	oFd1FvFe5jO5MXNdnfRZKIISJJz+q8HmQeIaV4g2eNZonmzZ4P1v9LkIvgarSqQjAM75sPNuWrk
	cC95m9exJERrNxoAlGFaUU3RNSrloFluDsHmMBFbFIVfOv2QM5oJua/KuL/w+aqDdkUaQjgQ74I
	wenRT9LRBkkvIlVx7t3kNeKYBPgNwjaVjF//J2YMwJdW3UiTrozHNr32zZaePJ/DxVhHX+kK94Y
	HJEYrevDgyr6ZTmF7tPKoQD+jlcvnFrt0j533knLAMa92WA4geciO6vZ12HQCqYOL0VPiKiY+QC
	pTP/ghoLt/sLwMxlsthM71dhtP+S3PMwKVi/ivz0JsY2/LJz0atj1TW0X5o5IHP/+EJUnjWqSkA
	=
X-Received: by 2002:a05:7300:8184:b0:387:3d9a:d2d4 with SMTP id 5a478bee46e88-389fc93d683mr7765596eec.19.1797251567680;
        Mon, 14 Dec 2026 04:32:47 -0800 (PST)
Received: from localhost.localdomain ([96.44.128.241])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389f76daffdsm31531636eec.19.2026.12.14.04.32.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 04:32:47 -0800 (PST)
From: Weihong Guan <weihong.guan@gmail.com>
To: Igor Paunovic <royalnet026@gmail.com>
Cc: Tomeu Vizoso <tomeu@tomeuvizoso.net>,
	Oded Gabbay <ogabbay@kernel.org>,
	Heiko Stuebner <heiko@sntech.de>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
	Robert Foss <rfoss@kernel.org>,
	Sidong Yang <sidong.yang@furiosa.ai>,
	Diederik de Haas <diederik@cknow-tech.com>,
	Sebastian Reichel <sebastian.reichel@collabora.com>,
	Jiaxing Hu <gahing@gahingwoo.com>,
	Nicolas Dufresne <nicolas@ndufresne.ca>,
	Jonas Karlman <jonas@kwiboo.se>,
	Guangshuo Li <lgs201920130244@gmail.com>,
	=?utf-8?q?H=C3=BCseyin_BIYIK?= <boogiepop@gmx.com>,
	dri-devel@lists.freedesktop.org,
	linux-rockchip@lists.infradead.org,
	linux-arm-kernel@lists.infradead.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 07/11] arm64: dts: rockchip: rk3588: add an OPP table for the NPU
Date: Mon, 14 Dec 2026 12:32:29 +0000
Message-ID: <20261214123230.1896182-4-weihong.guan@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20260922080114.44662-8-royalnet026@gmail.com>
References: <20260922080114.44662-1-royalnet026@gmail.com> <20260922080114.44662-8-royalnet026@gmail.com>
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

Hi Igor,

On an RK3588 laptop with mainline TF-A v2.16.0: pinned at 200, 400,
600 and 800 MHz and through simple_ondemand (which also visited 700),
the rail at 700 mV for 200-600 MHz and 750 mV at 800. The 900 MHz and
1 GHz entries were deleted in my board's DT for the test and not run.

Tested-by: Weihong Guan <weihong.guan@gmail.com> # RK3588, 200-800 MHz

Thanks,
Weihong
