Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797214220;
	b=r4G4pEK0wD69YFDACR8aWYBdx0gSdR2CijfBj9OPMs18ibzxS514CuZAi34YnLC2NlvI
	 OSv3BO5yQneaYVcwYobzr2Bdo5PQ5e7tWAywJqtYbJJrdn6OZ5T4qNDGSsG7WGXPHTtBO
	 eZ1qO6xwP+30QAhaVKbH4j3noR+qbIdQyxDDkTTjkCp++hDSiXxwCZ5NNsd/0SYRzCu7Z
	 s531eUqa6z/nVTVtFcY8IIBsMNwMCOOgmLR2VGzRR2TZYwVbv23dgI63fmvyZy9XmZacn
	 0uCD+8URzxieZi0wNHNvovbyINdy3Ij0Pz6KDDnD3nxSoh0HJrsmak535fl8eBmLTPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797214220;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=PAoh0oY9W199HxkiTACR5uPxEdEQOt1u5YDEjixEHLA=;
	b=17mLaeEfesm2qtf7oRG4UfbhVWmR+jP2u11gghb0qFmSEw2LyFymRrQjPvUE81gJbue1
	 0fLwKOSwGx0iVQoXb3Eyr99ihzk2hBX2UnSqgKfDxbbpbbL6nQ7UARdx/ZJrRBB+7KLPt
	 BZFxuRRSmVFk7WqNOjXnrEgYZxQu+V5g88/4Fxk3bRGMJU6bZYhWzusSAeox450WM2LLs
	 kWulJlQc7tzeVVjctJGC2wyIIsCIPi1IjPfkhp4QrKZAayDsGkyjL5wWHakQimoYwzXZS
	 5NLAF8uVgG/hi7aozftBF2zoFe/WKOV4tyLDNzbdevIC79Cav+6xLjrP+huEIQK2i9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7O0VFEw;
	arc=none smtp.remote-ip=209.85.160.46
Received: from mail-oa1-f46.google.com (mail-oa1-f46.google.com [209.85.160.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A599606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 02:10:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A599606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=T7O0VFEw
Received: by mail-oa1-f46.google.com with SMTP id 586e51a60fabf-4ada9579947so1713241fac.1
        for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 18:10:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797214219; x=1797819019; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=PAoh0oY9W199HxkiTACR5uPxEdEQOt1u5YDEjixEHLA=;
        b=T7O0VFEw9MP/B9gXCHz83gTrZ886TR0Ach1NMz1egjup5Exte1v8HZEtyCSmAo17wi
         SAfSdGroymMTDX9w+/PD6hcB/QfqifvyTHn5PixQvY+SWSTzzS71vaTfZaaYKoWtvxYE
         qGKRqt0M/hk17qvFgZzWOs8eaNt0ayfQhEbaciiUAgR8j7/DpuYGxQha5vZP54cGYiEV
         vIGnSBStVlBEMSsS3zUJVcVERktKzSVK/VU6Rgz1C2DFUV8sc7J3lfqgY0jrCPblkYzu
         rxOVQA5TFMjJVRt9SJf5jfR22RzvdoPA8I/b14bHG9Ti6JTEPeM53egN316DgYhawND0
         e9Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797214219; x=1797819019;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PAoh0oY9W199HxkiTACR5uPxEdEQOt1u5YDEjixEHLA=;
        b=SIiPzmD1bc3BijNKStSTxHYAhwRFu/AEwrE6YIIP36twXSG/ncipnXTlDAPgA6XE+C
         85wf0L5EGw4O7H3Cz2c9/Cjqe+Bfg689Jy/WZtHmL+CPhK2O8q08ur5JxuMONplrda+o
         BSVLoz+8yTjtNPOONx79XhF3++H/jgk/sWBBXZqxr0ulw2h1/CysuA45We0UTaphHQ5+
         /i8Y/Ziunu4pv7C2i411X/VhjhoUDs40a0RpkxZHPP+5AjkIHjgdmr6E02Bn9jRldxhe
         H9/OYqx57scCHzgHw4TxsiQbnp3zcDN/IqoZfEwkMo4Kx3VwpLzhd9ya2jiEBCx2m+CO
         sZcg==
X-Forwarded-Encrypted: i=1; AL+hErGwKOzr2uj1vARQ2eKTrWsLgGJ3VEZUmdqWoE++OLyJo5oNg7MIXzgELVm2YcwrWT/mZSzIbTStVvHB@vger.kernel.org
X-Gm-Message-State: APuU4Z9cKBEiTxQtidnUISMacWe4gnjgBgngogP9kO46nL1GN7Jbr5CD
	rAqS49stpiMHoH8o5Yg8IksBCvaEu2XM8cnXtQ/VR/+mnqBHWCRwBv1n
X-Gm-Gg: AZFdTZfO8VtPz7rmf0dviR71Sw00xFrxOMkWPp43zsBPi/xbPqqF3/sCMshpswdkVDT
	JWxDN1zmtI3s41+omfpW3eewu7hC7C4/YvAJpg8zWWT4BIq608BcJaxMe3lUr51YumORZotaygh
	D6FZ25PuM5XvZE7gwbE/gU5v7A1sHbSxp13sAxT37Lo61rpIWpiABnWTWxJm1E4ahoRyU8unURF
	4Mcqa9GEaaHbCgbFHp82GPec5lnS+kIyiQF1xp7gOANM+5adhAe4x4V77kZN/vdC82GlzmoLRQH
	7z8lMQuA+wu1+TuvSS9Z2scviZ0XxF9lRIFWOQrCxUVqSeiqOUa9krbagwej3aEMd+f781/OLHu
	0dcOe6q31Q19nzC2vzDXkNUW47n0cSOW6E8F8U8+HP7sZqSM+kOs9XQaa9OUUfiQQO1vN1UGmM4
	b/oofrHnG05RFAgMOzjEI+RbgpP6THi0YSy2VHT7L0S4u5pWd7Q6XFaFCMHQG3618ATUPcdX6ZV
	bt5Ps/8lHSp4UkOeu28X1k/3+mmv/zTpPme8nWMRz/IEhHgCUnqwPMtgCA+PiP7L52yqkMQQIt8
	J5ifREtBuPfSIPtsThXZiCkRZG+IQUubBuJ9r0bjywwNcVlaVx0WaTXCVT+PjHx5mwjDh7lu4uF
	iihCvoZD3YCMXvF6c/sbJFwkyFeq+fOU0zMJoQkFLnIMZ4gx6vHk=
X-Received: by 2002:a05:6870:2c8f:b0:494:988d:1a50 with SMTP id 586e51a60fabf-4fef42e3e7cmr4594574fac.30.1797214219512;
        Sun, 13 Dec 2026 18:10:19 -0800 (PST)
Received: from desktop.. (S01063c2d9e67a48e.wp.shawcable.net. [50.70.126.132])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4ff5ba8c856sm3928046fac.14.2026.12.13.18.10.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 18:10:19 -0800 (PST)
From: Jassi Brar <jassisinghbrar@gmail.com>
To: muzafferkadir@mainlining.org
Cc: "Joerg Roedel (AMD)" <joro@8bytes.org>,
	Will Deacon <will@kernel.org>,
	Robin Murphy <robin.murphy@arm.com>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konradybcio@kernel.org>,
	Bjorn Andersson <andersson@kernel.org>,
	Abel Vesa <abelvesa@kernel.org>,
	Stephen Boyd <sboyd@kernel.org>,
	Brian Masney <bmasney+clk@redhat.com>,
	Jerome Brunet <jbrunet+clk@baylibre.com>,
	Rob Clark <robin.clark@oss.qualcomm.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Abhinav Kumar <abhinav.kumar@linux.dev>,
	Jessica Zhang <jesszhan0024@gmail.com>,
	Sean Paul <sean@poorly.run>,
	Marijn Suijten <marijn.suijten@somainline.org>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	Krishna Manikandan <quic_mkrishn@quicinc.com>,
	Mathieu Poirier <mathieu.poirier@linaro.org>,
	Manivannan Sadhasivam <mani@kernel.org>,
	Kees Cook <kees@kernel.org>,
	Tony Luck <tony.luck@intel.com>,
	"Guilherme G. Piccoli" <gpiccoli@igalia.com>,
	David Heidelberg <david@ixit.cz>,
	phone-devel@vger.kernel.org,
	linux-arm-msm@vger.kernel.org,
	iommu@lists.linux.dev,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-clk@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	freedreno@lists.freedesktop.org,
	linux-remoteproc@vger.kernel.org,
	Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: Re: [PATCH v9 3/8] dt-bindings: mailbox: qcom: Add MSM8952 APCS compatible
Date: Sun, 13 Dec 2026 21:10:15 -0500
Message-ID: <20261214021015.2367509-1-jassisinghbrar@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261201-msm8952-initial-support-v9-3-06eea7c97f69@mainlining.org>
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org> <20261201-msm8952-initial-support-v9-3-06eea7c97f69@mainlining.org>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applied to for-next branch, thanks.

[3/8] dt-bindings: mailbox: qcom: Add MSM8952 APCS compatible
      commit: 7045c2c5d3eb

Best regards,
Jassi
