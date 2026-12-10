Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914081;
	b=J0Azf5eyBJd5F1I/Jw+aw/H1P7dl5A2yv6Xo/3YrPdIf8ZhwT64VJAl6u12RF5xahh7K
	 62UtCUQrNMuGrit5/Hw9JfNguw/7r8nvCb786h4h//suuX8XqUctoDh5MFgMM32m7tknw
	 1U9LGQpx84Un+fRdv4opHUlxhzHq5xOa2Sv5x+gJhxraoNYC8st6DHSDzdZTfByRUIVh7
	 GpXUyEyXlvNz5OzvnXbJZwc2QPezvrG+89S1nQoMeOvwE34prUXyFtFhgtpq0DYu8OlCx
	 OKeQ+mBWwioy6lUJiNJyysE+oN1C21h/u4P85CWG3km7LUWy/xJqweEULsa/OU502vw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914081;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=aLvEzEloJW2QKCtcBhRLCEQwE+2vtNOs+XHi7nEUQ+4=;
	b=E7JvUgb9+hJ296KE++6xm1b7hshXQZvEGGV89IkbcQ/d9olJrXYjs9HDHkB05/2cMdjg
	 AfwvcQACrdbaA9lb7oGlY1Pu3aXZvQQM2isTo0x3pOX9AZJxW7Rb/i/XYjb0TNVfJ+nQb
	 UdW+2JRq49fe+TO5KejE0gnGqgQQAb8NHlcHoa8p/xJNGdD+vcj6yVukSw7InAw+vie75
	 UkZbJ2XcX5/XUyW0/mUxTQdjoMGMAGBSEaCWo3Bv+6LsAUXyxmngc0SDCJTVPJnHIqSSb
	 jPTXa2SmGlrynrVmTtLmnwmuo1CqrSHwCBsj4pBkm1ORWocrT+b3TAMtZTn3/RtEkdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aUVeC+sP;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3891606A338
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 14:47:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F3891606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aUVeC+sP
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc1cb35093so5377015e9.0
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 06:47:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914078; x=1797518878; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=aLvEzEloJW2QKCtcBhRLCEQwE+2vtNOs+XHi7nEUQ+4=;
        b=aUVeC+sPh0zTBytCsXRG8cmIrQW70ahTOz2oYvotJVoi84P0jjL6XyQY44SNJv5mze
         AWwI7WLZ/HEmvD8hrPzYsWGkkzFAWvgd2+58wC18aslFMZozPBtTYLXjQuMWzc+llug6
         LJuA4aApfnx09rgGVYHdmwyeiyDT9j5OlB9jK2W/phQS4es33JwfxDJbcB7G7xgVDKGY
         CZpRP9LVYYvgUBTrQfyUifOhbX10T2CJiR5Izym/8mYcPn2BEVoFZNqODvr6c+QVmO37
         wQnTGUW0ZqcItw6IGbQ7twgZF6X1nPTyhw/vW8VHZOFfi4cGzsLuSMtZff1U3BPpvXbv
         aZ7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914078; x=1797518878;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=aLvEzEloJW2QKCtcBhRLCEQwE+2vtNOs+XHi7nEUQ+4=;
        b=U+R87NbolyWBN2SgM90PYeFe56lqWS01WFsEcArSXnvL/STis5Vdfm4sr3bfhR7Tyy
         P3yU0hEEdOpp0WSl9s34W7ZMBsvcDImqr0etGfT6qTZH+fxVwEroQoYZ51vtVlKB7pW0
         HmCfvkimzN6buAhkLRsvrsAvcV/l9GSdVWCq635fCJ1X/7VjCl1Q1V2qQNkm5PiIc2Yi
         ZEfT3M2AGDMtyol+YNIEBBpx9/CQ88EFO8dT+YTM2bUuuZ2pK5Kik7+1nTHRpOkual7s
         L2xinXeIXBMsau+C77z1vDhU5SsmDt6I5vPHgFcykgEOwcuc4pBnG/UGLqfDI+NGyocn
         kJ6g==
X-Forwarded-Encrypted: i=1; AL+hErGH/X7r0aEoOC5TDI9OYf2xYxgHII6iUCS0V/QuHZVUyZvXK9OaTgIYxdFSR6YZkv8wPm6QgkgtCiBu@vger.kernel.org
X-Gm-Message-State: APuU4Z+1leT4cfApugvFgnywOmx79ZMxeapRKdSZJsQp4oqHU1BWYZ7i
	mVgSllFKkwqHSJntAv+PPpeTd+UodpsFQnlJKKePXf8djPbxnVvpnEv4
X-Gm-Gg: AZFdTZeZg9mh5STtErYrca/de2ScVgnX1nN52rVqKaAY16VOBzRFPLtN4wXaBuSETVY
	DX3BZVLkLyIp2xpRPf/4kC3W+ybUmTJKb4hQCBcLQsfDUwWtjotGa3C/7WHxb8uIJ1ig7Lfra6u
	+6wr36nLaPijZmOoAfxWscQwY2BZrxilfEgL6tIYFBYWHZOEigfACD9zD2Govr7aw6/APRthFIL
	/9SywXxnixpkpabtsrn4Xh8E/zPOBG9eTh4IMXzo94bl6l8A2iKweQ2dZdX54JTUgB4dM5UTt1D
	j4I9d0yGM4pLQdM0OJf9eFZPhMCnqymRPQ1+JfshYWRoQRWDvGDayOmUrXfp/C7krGpmPoI+L5h
	So75DT3ymVAoCCTksIshXlzi9Y7BPTJHV0v2QZ5HjTYUbmFfQAZvwj8VEvmRAKtj6eapdiy9XFL
	23E2srRNVP35ulMZycNopuApKXDymanL+kREWezVtSMpIZKdI8e2bFTyXlhNNoHLGzfjt5qqicI
	I8ugVE7j0K1Vr0mwrqJVxGx6cA6EEbBSl8RY3GEud0gsAEikIcKDSR/B9eUWrjb6mE2qGlDYMxk
	ayuJKALei479drenttiUA+kpcBoM5O4rWGHMs9QfqrKVTlqdmX5j8yctUJtzwqs=
X-Received: by 2002:a05:600c:c108:b0:4bc:2434:ccba with SMTP id 5b1f17b1804b1-4bc2434d488mr14909235e9.5.1796914078321;
        Thu, 10 Dec 2026 06:47:58 -0800 (PST)
Received: from flare5 ([212.58.121.92])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc1a02585dsm66405405e9.11.2026.12.10.06.47.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:47:57 -0800 (PST)
From: Stanislav Aleksandrov <lightofmysoul@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Bjorn Andersson <andersson@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Radu Rendec <radu@rendec.net>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	"Joerg Roedel (AMD)" <joro@8bytes.org>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Wesley Cheng <wesley.cheng@oss.qualcomm.com>,
	Vinod Koul <vkoul@kernel.org>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Herbert Xu <herbert@gondor.apana.org.au>,
	"David S. Miller" <davem@davemloft.net>,
	devicetree@vger.kernel.org,
	linux-usb@vger.kernel.org,
	linux-phy@lists.infradead.org,
	linux-crypto@vger.kernel.org,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	olteanv@gmail.com
Subject: Re: [PATCH v5 10/10] arm64: dts: qcom: Add Samsung Galaxy XR
Date: Thu, 10 Dec 2026 14:47:07 +0000
Message-ID: <20261210144707.3847891-1-lightofmysoul@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <sashiko-outbox-261308@kernel.org>
References: <20261210-halliday-dts-v5-0-43cdd5b695dd@gmail.com> <20261210-halliday-dts-v5-10-43cdd5b695dd@gmail.com> <sashiko-outbox-261308@kernel.org>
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

On Thu, Dec 10, 2026 at 02:34:58PM +0000, sashiko-bot@kernel.org wrote:
> - [Low] arm64: dts: qcom: invalid chassis-type value headset for
>   dt-schema 2024.4

"headset" is in dt-schema main, it was added after the v2026.09 release:
https://github.com/devicetree-org/dt-schema/commit/bcb597bbb0c988b490fdd6ed08d023d6ddc538b9

Stanislav
