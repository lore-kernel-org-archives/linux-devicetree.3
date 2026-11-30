Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796056033;
	b=gGDHzBEoqgxojXz57gVLV3+a0Y0rTP6qZfxOszBF42ioKnUBOXg47ELGFLCVxa4BKX7r
	 hu3uVv1FIF4CY6UwNa2fHM8FL/0Y+htjcCucQ8qGHDeeY9JCoZ/AT2OVHCBAhKJrV9JiD
	 A9W2VJLkL00+yQomyGgskjP5e0mm1FaDHI8jy03HomGZFArV72H9p0SQrgcC0vmP3AaAE
	 Ssv5fLE1fGklbMxKamUdXmWdUgGT3/9iaB6LC4zwEO62GYHMf+mxS42IcdWKBuDDdRgQU
	 0mYeL+HPOtXBciVNNFo8bkXp6Gq1elDmmpJXmvD/yPIFd6ejY5qDd6xo9Wmno3IBJuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796056033;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=9n9xW+OUl6Vplkd2T5WbzFUPf9QPwP4jREz2h1xomgo=;
	b=0g2hql4LqZ5JZiqJW5dGBr0BunbogARL930GWaCC/KqxVhxmMi0aOMSLHCDOk58elPSh
	 oYAk6KkYvrG6qKkA6hOH2b7nRDX81BhwaMeiPlSg1AtMCzGVsR/cLt8b01RYLDlN3gnWk
	 cLKH5F1dctFwNvi8p9KEhhgK0Hk0NL5mnSn5uP2bJamMt4JwqiGXlPC8M+Dgm5xGQ8Szx
	 IWXsWV8tCVeUQFKifRox3PLg/eEfi4St0vDO8LO6VJlY2WbhKoj7+a+JKA4bTYKsUmwby
	 S4jCzFtw26/yOrMrLpIvLQvJizoocgy49bSswtIdYeFntJjpJD9qk9hjKWqZWtO1VvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XgUA9ug+;
	arc=none smtp.remote-ip=209.85.208.171
Received: from mail-lj1-f171.google.com (mail-lj1-f171.google.com [209.85.208.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 388C5606A31C
	for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 16:27:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 388C5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XgUA9ug+
Received: by mail-lj1-f171.google.com with SMTP id 38308e7fff4ca-3adfed9a887so98322461fa.3
        for <devicetree@vger.kernel.org>; Mon, 30 Nov 2026 08:27:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796056031; x=1796660831; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9n9xW+OUl6Vplkd2T5WbzFUPf9QPwP4jREz2h1xomgo=;
        b=XgUA9ug+Oebn1BWTwrJKf/t1tAD+C97yIUEIMKB9LPV5iGvwnbSdSLmyMAa4QoSsr8
         TJv9VuHWdGuAft5rl3S+aZ7EJRlSYuNbmtjKBTcGQyZ16/zsMnNvhML0EQ2/28iK3Cdb
         KGe/iK2A6SXQETWtNvOYlL5GRH9dgIPhg9BL12krGQ34RlTbg8cYaXfT29Exqrtc5Aj+
         XH3IDdlTX9ZRZ1F68KrulI+jWKVB8K8RaFOp5XMtfXQs1F/vpvw2RuHanw9oKQXrwzb7
         qWnKk7Hp38QUJDDyt3xu2AbGzUNJ1or4SUMhh5Rq40sIROhOsLzkO7zyDhjHJHFUZ10c
         yymg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796056031; x=1796660831;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=9n9xW+OUl6Vplkd2T5WbzFUPf9QPwP4jREz2h1xomgo=;
        b=Ye+t1IbMf1BPqSn1BS7dY5JW1nRRf1UiFo14vLBBwKIMQ0ApTj88G6H+bwqpguopSU
         2/kLNOhQBYkvKlKH9aA6/zNnjgVOGqyMujqCWhH43FvkbgU838yJUqNesYtye7TZHmi6
         6y0ZGWFf1FB7jQCaa4PEN4CgQ8SlQal6klSNMIrBHPET7c+B8CyKJigfCdr684RdD7kN
         jaj1q+wtfRMLmGJIJDgQuFQ4IQ+FbirRwqvxXezUc41enh5rlH2vOOgp4oHcbbionl5+
         1bqvXw2dYXqjpsZyzN6w1MeyFCfT+I4zgisUzt4qC0cN7aMJdluMIQmWFLiBxEx1LudD
         Hcbg==
X-Forwarded-Encrypted: i=1; AL+hErF3o1TkmnrGhYMa0jrYxP0ig5ovUwKWypgZGOnjUMwO1CM334lKaztJmD1Gf9XuWfScg0HjE5hGqL7c@vger.kernel.org
X-Gm-Message-State: APuU4Z/Y+sixpn2G4+qDRI4FXZIfQMGPqOH56hEXHSCjcUkXkcLkjoY1
	TSI8HPClHGdFxt4sByDwgXF5oSPnrTBzOraEtulkE+S6CbYxR490Ezfi
X-Gm-Gg: AZFdTZdQXGLqYMiKfbw8QSz57OeJJt5C126X6SZOn8Ko/bHRZysASyHctUDPtwWknlQ
	YIa4BHewvBis5XK8jKsItwKyt4Rm/DrG6jeaN90n22IS/SE65zl8dZ0Vyk2tunvLdRlRLCS7o+W
	593EUu9FJWZLclzMalP+SUF4gD9XsJbUN3v+aU1cmHRMuwDwTAyCwHphcqHdJJySsjEUlkBBmnz
	arbWQDmpha6wvOoh7p6OlbP7arYFI/LprxviwIyaonWIIutsS8dRV/VmuXkPE0JnJd3CsxWaNRn
	ZdNmhzJlVAlkVe0lPrft39Z7Z3Wogl28zaLUw/1eQNbGKHeqklI4etc+3GcQPF0V8Ij/QK4xGkG
	eYm2sD3Fawe9pc9or4XhtAUic5d+V5dHx9EMP7bwp7S5rLRzKXQBPVEFYtEK1Sbn9LxSp1GIBEb
	L65mxoArWL7Qc2vpYPw6q18UPuSu7AdsgjU8VQbzRRVKAMiRdqJE03VRvdpb/TmQQLweNGooZAS
	PZGbPsPp3XrYTK//UyJnDSMZndQS1W+TKFHqoROQgRoxWprEoG1x/iNURCbUS4Sw+UJJ6kkn5qQ
	Kh3VDJDFhcRewHqGBy47pMO8aiuHoygGQa/7Uvi7CCQlL1+IXJ6P6Q6ZErsajk0MbEywZpQveJZ
	1kO8cNtLn90xeQl+kYronq6SX0FzJXhSYpRYlwOG7NyzH1UOm29JUHalfRxcLAwoBZs2+naSMCT
	PIim+vwaKXdXI0q1BmuoGgM7OuO6KQCZQ=
X-Received: by 2002:a05:651c:a1ab:b0:3ab:2a19:8624 with SMTP id 38308e7fff4ca-3ae7f9b1f9emr83820031fa.5.1796056031334;
        Mon, 30 Nov 2026 08:27:11 -0800 (PST)
Received: from kompukter-Systems ([193.25.177.41])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3ae8050fdeasm90175201fa.15.2026.11.30.08.27.10
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 08:27:11 -0800 (PST)
From: Andrey Derkach <gabin278@gmail.com>
To: David Heidelberg <david@ixit.cz>
Cc: Fenglin Wu <fenglin.wu@oss.qualcomm.com>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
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
	Casey Connolly <casey@connolly.tech>,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	mfd@lists.linux.dev,
	phone-devel@vger.kernel.org
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm PMI8998 haptics driver
Date: Mon, 30 Nov 2026 18:26:56 +0200
Message-ID: <20261130162656.1178045-1-gabin278@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130161634.1162156-1-gabin278@gmail.com>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz> <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz> <20261130152157.1120287-1-gabin278@gmail.com> <527f2976-fdd2-41bd-8fa1-f6f155520d51@ixit.cz> <20261130161634.1162156-1-gabin278@gmail.com>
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

Same on a second PM660 (Xiaomi Mi 9 SE, stock Android kernel). The
vendor driver sets this register to 1 (800 mA). Writing 2 reads back
0, writing 3 reads back 1.
