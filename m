Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797423306;
	b=sCmCM9QSzYC4ojf2CLAI0mCb7Lm9k4nHR35x4SoLCVT6vfYqSLO8NshuZykAOkGxcgxQ
	 S44cEuYT+IOatmAocancwcG9lETQ70wzwrOOnpnNNB+rqRgascQwP44TRRSPLF6ZPQBPD
	 I/vAx3oA7txwD5PoU/y8cXgAxOo2L/PkGIigrgf3L4FonaU6PQu37ARfkvKZ+UNX4PioR
	 dkKQv9pFgcYGM8jbeVYFvWrXbXKpvg4Rf/DhYzKae+WVOY7jrVPBxtERrwrPquNSJmflK
	 co4I8qraHy7bwnIibC9XTweZd1crgF6n/tWnfal0Qzbu8O1bRuckvdxd/M4dV7qUQBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797423306;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=nD9vnkri92ZYbvzX6yGsNs+RLJQiXBmhYVjGiYG8PgU=;
	b=wbDoBOg1CaY6AEnENVqmWoXlOdckTx4K9nRqZkB+7rGZ4be8sRENAlsXO5FeeewN7PV+
	 TuHIF9M2MAQRRMt2SfzQPE15Em0yWEtK6TIweHplfqj5RQZLtCz9CGXmZigmftP9zZlQ8
	 DVKbHSCywt/Wtk7z5P5LaE6Ocgw0BZFwr4e9+MtyfUOncs3UfVfkzc6+PPPBzTsY/9ECG
	 OXaUBPbfdM4zNjNl7DgYtSwjSfah8HyXrq4Gs8nG8hUfs5PPYANvoqfwf9B1fJo2ouGK9
	 UTKuPWdtrAXdC/GU57tEI0DzsVCzFjoH1rpUD4dHOJni2aRVkJxIHDJxwA35XPJhUuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N88uRN+2;
	arc=none smtp.remote-ip=209.85.215.172
Received: from mail-pg1-f172.google.com (mail-pg1-f172.google.com [209.85.215.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8682606A322
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 12:15:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8682606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=N88uRN+2
Received: by mail-pg1-f172.google.com with SMTP id 41be03b00d2f7-ce1d6df6071so841338a12.3
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 04:15:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797423305; x=1798028105; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nD9vnkri92ZYbvzX6yGsNs+RLJQiXBmhYVjGiYG8PgU=;
        b=N88uRN+2LXcCM6/j5BAbrhCUS8aShOOeswOv32CKj2y2ZBzY9qtafV7o0M/01ZVESI
         j8xXoOKQlwCe9rfmBXB9TEIVcdsLylvTuvUTPagVx0MYs8ZeZvaH+dQuGFWqPQllJv4M
         96vCt54z5haiGRystYmozs2ew9Vih8LnR05xc747c52UVoaKD6wb/zhHLXFFf/Ku4Ihl
         A5Q10eQ3tWJwjxgBBBKwbapw2wstJCvdcDVJdBv5/kLFSa2KSJVsye7lo4aeQv+W4OOu
         +S8xvYYvQgjCbVPrd/bqiHdbxDSZvjXiFEv2FtchyAEzu400gQqGGRV7dHsN2GcYEfOI
         sXfg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797423305; x=1798028105;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=nD9vnkri92ZYbvzX6yGsNs+RLJQiXBmhYVjGiYG8PgU=;
        b=jCZLtWuvyUswwD8+BxgPiDXnVT58EfTw36BLyyvyWknvst9FmXtxy4TN/Or+XHJvgP
         6qOyaOmQF2GO2bphpE7bTF6hvqd7oiUbB56OpO8xIhtsvxCkVtqhzWx1fNTKRI3iZyiW
         gSaotFlnhsuWgaz6DNRIIh3TOB29SLwgWTvvUEg26hOB1CZeS+OdGBuF2QgJken0HH1K
         i0+d1bO+yZN89Z4rtXd1lsd0gJrFVJdgTR7oq94GWwoz0CXlcpDRd+3TSQHjxhxP+44A
         zl4nXk9JAC8MsykKpfVr+BKiSaPX3IMlX+KLDBkJO6ztxFR3+dOhJwKWiatx6C8+OEr/
         vzhQ==
X-Forwarded-Encrypted: i=1; AL+hErHSIhQzgqreVAE/E21iWgkd29D8Jany4/9cJ7PLwEhDMx0HaHxRjI7xR2SAMncmdJbULoxzjV4pE74G@vger.kernel.org
X-Gm-Message-State: AB4q+uFY1pYJtrQu3qURzpNzi94JXc8d/TagJxF4HTcHAgf0JSmfJ7Dn
	CzvHlJRFUltFPDU7dEE2cXSDWk2tC9PBG/tuc7NrEksndQEEMqm8wqFY
X-Gm-Gg: AZFdTZeBKEEM9XqalVOnLK1LQrSDGO2HF0WfTJgNQP/pfHbDEMvqu+ahEUcRkujskCO
	ASJ5oOlnqjPJG1GGPEnVW8FJ+BTy4i4ZjnqbWqlkiurfUwXYxzOAIqSwJiqnuDd9dXuop2p8g2Q
	8X8/9k1PPkpS5keompsjGanKcnx9/sfV07A096A0+yYK+UkmnvPHikRgTXa5jwJIETnObsusMy9
	U0tlJvDRcdU9w7kOG58wgIB+RVeU3pB+mzX8jP+hxBk4jx+mW8CK9OhxYV+/ewrXuJtu9WDo39N
	ye2x/3texGT82kT3IC35uP8gKQ6vmgRGuG7a7+c+Wwjs1sr/+HnLfx0MWhj0Ir+BrjxmuEQ3gHO
	3LxWrvsjI3tMliostgVoEXs5hKErsUVA/UV1NQl/POmJJlkc6OEss/JjboaXzmQPv5Uwqp5arl2
	LOqsHKDDCBaoJAgzAogOXaiVpJDqK0shRfbtUd2Kuel+aYqwLdN44kIB2Dx61lrhwvfM6ZwBi3w
	P5MCbQlN8/P0s7ukDc+h0X7+5vGxZcnwfxHcShure3kLzjU7cHcLIhN6fRhF9QS+mN91bmLhC1V
	rNwNg7x2WewPhkfIDqj83JJBTngs6DhBr2/5X1+r38kCElExDPQpAyC5WW/R8uuYSbFspyjM2Uu
	l
X-Received: by 2002:a05:6a21:8a89:b0:424:4bd2:e1bc with SMTP id adf61e73a8af0-4282da30523mr2393709637.4.1797423305069;
        Wed, 16 Dec 2026 04:15:05 -0800 (PST)
Received: from server225.. ([39.170.101.209])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3da80e750sm2560285a12.3.2026.12.16.04.15.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 04:15:04 -0800 (PST)
From: "ping.li" <leeonion.muyu@gmail.com>
To: Ben Horgan <ben.horgan@arm.com>
Cc: Ping Li <leeonion.muyu@gmail.com>,
	Yin Li <yin.li@oss.qualcomm.com>,
	James Morse <james.morse@arm.com>,
	Andre Przywara <andre.przywara@arm.com>,
	Drew Fustini <fustini@kernel.org>,
	Ilpo Jarvinen <ilpo.jarvinen@linux.intel.com>,
	Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
	trilok.soni@oss.qualcomm.com,
	aiqun.yu@oss.qualcomm.com,
	ganapatrao.kulkarni@oss.qualcomm.com,
	Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
	Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-arm-msm@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	driver-core@lists.linux.dev,
	devicetree@vger.kernel.org
Subject: Re: [PATCH v6 4/6] arm_mpam: Add support for memory controller MSC on DT platforms
Date: Wed, 16 Dec 2026 20:14:54 +0800
Message-Id: <20261216121454.1333864-1-leeonion.muyu@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <103139a8-77d1-4b47-b69a-260f32da7b79@arm.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com> <20261214-mpam-resctrl-dt-knp-support-v6-4-d66399ede171@oss.qualcomm.com> <9edcc425-0884-49bf-8402-0f435af052d0@arm.com> <4b579e41-56a4-4561-8186-b82f87cd38a2@arm.com> <bd277f56-2230-4028-960e-5b4ca1c1da0f@oss.qualcomm.com> <103139a8-77d1-4b47-b69a-260f32da7b79@arm.com>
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

From: Ping Li <leeonion.muyu@gmail.com>

Hi Ben,

On 16/12/2026 11:26, Ben Horgan wrote:
> It would be good if there is one. I expect it's still at the
> experimenting on fpgas stage though. I am not going to impose any
> extra prerequisites for new DT bindings over what is imposed by the
> DT maintainers but I was under the impression that fpga wouldn't
> count as a real user. Please let me know if I've interpreted the
> situation correctly or not.

On the board DTS: providing the complete DTS file and merging it into
the community may be a bit difficult - it needs internal discussion
and will take some time. That is why I initially shared only the key
part of the DDR MSC node, which can be made public directly.

Yes, we are currently at the FPGA stage. We plan to base our
subsequent production kernel on the 2026 LTS kernel, which is also why
I am pushing some of the MPAM features our platform needs towards
master. If some patches are still under discussion when the chip comes
back, for example the device tree series support, we would have to
cherry-pick them from the community first for feature completeness.
But patches that have not entered master cannot have their quality
fully guaranteed, and that is not what we would like to see.

Actually, I initially assumed the DDR MSC would be a very common case:
after all, MPAM was introduced in Armv8.4 (as an optional feature),
and it is drawn in the MPAM specification's diagrams.

Thanks,
Ping
