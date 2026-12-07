Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639935;
	b=3VJr4vV7CoHyVuYoawqyilGfrmS/KeHBWtPHWAz0tEFyKl9YKggeVQGIEb+UO1bBlcI3
	 XoMu3l5IZfwMnfANYl7QkHm5twURdjbnEEhedWxixVhEd3KzwWFOOK5ZtqOv5Tnxye4uX
	 ZHPvWNrYf+qtZTm7u+EdaReM+zykYQ61Ey7dRHolATjTkQtLVQlRejI8m7cfVwlQ2w05R
	 3g2hnbyiKSL/Khn0xFI8Llr+WMsUPpcvSWYv1MrO1o2iGAGT+Glx6/ieTkFRePiQePl/9
	 PqNNCfb4zmpGoJXcA50KJ+7oWK07VFcuN7hbq2vu2UXSmcs4CrefuvSvKuXXS3bop/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=jPSnCkiDWfi+uhacHIIsVf7rPpQIaZ6qgQgMcxqTPT0=;
	b=3FqAnKtqWEnfJ76twbItnC5a1jFMkUmbqwCRsp1Kag6wHMgOD9YP92guPnQztEAwe/T5
	 pT1ftDb649JeuMJQLQevImM+lNatUByD7DMhPmnkrlC5jGZVdebx/pkiNJ+8A+RkZnfRh
	 UNZyqRYze8PmxTuHS382PVgx1RhSzkZlGk3/h80voQzmmshMYg2mIMy4rximID/DS/Uj8
	 pPN3TgbktRPGJZX2r9JUYXb0Q39KOYmBq5wCjSeq4rjwYUD6TPYm8iVVwzVHJS9kCp4dS
	 nei+/h5T4qTfOirwLwQcidRd49AI6kzwjtpDU/rL6IXAG5vHbQJ7iXya0iAV2riDUwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AseNZ3+D;
	arc=none smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D286A606A324
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 10:38:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D286A606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AseNZ3+D
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3afe9073bc3so24913181fa.0
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 02:38:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639933; x=1797244733; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jPSnCkiDWfi+uhacHIIsVf7rPpQIaZ6qgQgMcxqTPT0=;
        b=AseNZ3+DPx4bOMgXkL9oIn6vw/NbsC1atwwDqd3ZUvnVvTptVEd1pxI4p1a6ASMzna
         vgizOn6x+F05kLac/suIrLh+by/mIUAKHvctMg0GnvEeBWfGcVEDDneNO4PGyAzhVZb7
         27p3OB91kKoTlleYNZLE6U5B8fZN1t8jsEZOyGUhafDqPTeuZOPUFST3vsjGGXWLeZxf
         /xEnk+0CrjzKHetQUOJTX85wq1kuXQgeP0vDp0AtSrze3nVgIIAwOPkjlmalt4EuxKFb
         dqCBDANqdVD/Zms7Pki2ipmuA8UI0qgJkt+3z58ms2ir1UXnh2HlDkDLlbCPA2A/mmon
         qlfQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639933; x=1797244733;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=jPSnCkiDWfi+uhacHIIsVf7rPpQIaZ6qgQgMcxqTPT0=;
        b=a3yyzh7QueEr1mgONk0aKdB07cBX0Xxtfa0UhF5CLt9FLwy+6I+dMk1CXTOgtgSp/T
         rRY6Oh2UETwqk6kqjfmLdEMCF3VH2uWaMNPtTQ/IBKAZ4FDQd06slxbHaM1g1tSF+ol4
         12OgTmo1/plmyA09PPxNdARb7Q3GZ4ek1BRWg3gC23m0i8mu1gjgV22CU+7wguJeQ8zW
         POJR8dUn6+t2zqWgRrKl3NKiNye7WcPnkrK75jro49KJ+1cmpC5haiuD2Y+WWYiiRSG8
         Jb6fMtBxH9F51R8DeyNdI02MqTz7tPLHBTjRhHMACyJpWVpCQSWml4+uF8xQ0do1Ybcj
         eLjw==
X-Forwarded-Encrypted: i=1; AL+hErFQxO1EaLkmerbhaGPRkEvzQ0HMCVNxMkfntjEG1FPhI/H0E+0pc7jvDTY94Ufv7oLD9dp1vTaj8CP5@vger.kernel.org
X-Gm-Message-State: AB4q+uH/u7Piuk/EyYuGvU6+hr9pGtoxmva73Tf3DWQvUX+6AEWfuH4Q
	mJQCFRNxaujj5HztezdUvt7vi2SsRbkztfZOc7AGl6ghMFSCf40+bB6y
X-Gm-Gg: AZFdTZcJH5fufyOE2ofENlZAIms3y9DiGmvOPGzgVrxjWzh5dZ1KIhTEZ2iyCxPezGL
	FfgNhl07gY97orNtffX2OYhVTluBbkIO4ShEKMHijH3YTncyIAkHCbqHzfFsGmzhgNdvptkpsZG
	YA/tstWbzPClD8h4q1BSY64K+1eFrWJurrMxksJREV3UHAN6mINA2jGphmZegSK8WCjkYgaTZHT
	j1CYJHOW1O0Dz9KlaZmap9w0uP7GXk8HTdpL8OnlimGcWgXEOMsyyMe2mmqpwFQTEngJgk/SPhO
	06oqrQIQ53VEPOUWZhyTjKvLJu7gAhaHw5U2dLUi+kxzF6aHkHr8WgONRnEWrsHqHRCyA/BeomZ
	PE+TimlQ3hn51pRiIP5Uh1A9BlCu5OYed2XpMWdAyZgRPuWSWeG+WO0UhWzL7UoQ6WlyVv2/WeB
	AuNtInpAeD3s6lRcCcqvDzzkEK95XSDFj/X7rfGrbAlE/h6ypz1P64VfxKG9trIY4ZaCB9h2vmP
	dirJE9Gf4ZbnpdxRpeJkxZwCIPO36s1CaP2y9k2Kxzn1JOBP/CIMYDY6E4flb7s8Y6JN6aewZV8
	lPBqvPiilgot9M454M759KQZFP5MSUmnONZVFHnmlPnpQ/gANe70Tcctf+IODeGn9dtZHaXgmRI
	dy/pKcQcVmT4oZcOZfQVc4dDBZgIHDKRPvaoy8J0ATr5gAqTjnuE+0Kk4SVyUgeRYm4GApIummp
	bgA546b1v35QTGeBAQxF4XnCPjaO4TOn4=
X-Received: by 2002:a2e:a108:0:b0:3ac:e25f:3082 with SMTP id 38308e7fff4ca-3b0044a6e20mr23884541fa.23.1796639932815;
        Mon, 07 Dec 2026 02:38:52 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3b00376fcb5sm36476491fa.12.2026.12.07.02.38.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:38:52 -0800 (PST)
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
	Alexey Minnekhanov <alexeymin@minlexx.ru>,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v9 03/10] Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998 / PM660 haptics driver
Date: Mon,  7 Dec 2026 12:38:45 +0200
Message-ID: <20261207103845.2548058-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261207-qcom-pmi8998-haptics-v9-3-96f5d7ab4ee9@ixit.cz>
References: <20261207-qcom-pmi8998-haptics-v9-0-96f5d7ab4ee9@ixit.cz> <20261207-qcom-pmi8998-haptics-v9-3-96f5d7ab4ee9@ixit.cz>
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

On Mon, 07 Dec 2026 00:12:54 +0100, David Heidelberg wrote:
> Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998 / PM660 haptics driver

I tested this on two more PM660 phones, using your codeberg branch from
just before the posting (754bfbc91644). The only difference from this
patch is the old name of the ERM property (qcom,play-rate-us instead of
qcom,drive-period-us). The driver was built out of tree for 7.3, with
devm_kzalloc() in place of devm_kzalloc_obj().

- Xiaomi Redmi Note 5 Pro (whyred), ERM: ILIM reads back 800 mA, the
  first play after boot works, and so do rumble, gain, 10 ms pulses and
  unloading the module while it plays.
- Xiaomi Mi 9 SE (grus), LRA: the same, in both auto-resonance modes.
  Auto-resonance locks within about 30 ms and never sets the error bit,
  and 10 ms and 15 ms pulses work.

Tested-by: Andrey Derkach <gabin278@gmail.com> # on PM660 (Xiaomi Redmi Note 5 Pro ERM, Xiaomi Mi 9 SE LRA)
