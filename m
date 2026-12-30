Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798627398;
	b=O+zWNX1HRBEGBZ1nNoDfgQucX1zi0HAeA+v8B6ofV6XqbwoFf9Q86bJtnt5HE9sNzpoM
	 IE8Y2e8TQ0BnUM62aNMyoW+iwn5iutupjiSwiFUOeELSnjgL8IboI7h96LQnE+fgYaYzw
	 PDaW7iGjvZCUQZ4CfJzUafu/QfX0JeTGfAdgVBJ4cX9vzL+CZNDyytZYKjoTcjeb+69Od
	 QF1ll2Gs+UAWWfcBpw/D93zWFdJiWmG4tPBFI/YhBgjzlZl9ah6euIB8YZJBE7MR3Wa/Y
	 PKgfaNmTYX7F6vNKbUNaDf0O7eFY7gmeuz/7GYDYcCud6JqneCCxy1hbL3FkJ6s5FTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798627398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=zjMQdUW4Uh3XZk68E3qhVt8wlEpHoXLP0m/HjDLXq7A=;
	b=RJ0pUbOgaKrqPCib0ca3gngL0aJTs5riY9rkAxy9v+4DPwVAw7W8eQ1hDIkddXlBR81A
	 KFpXGB3BetoxFDHiyjT+fa55N1TAxLexZQ2duC9E9IUbXRrL6K0k4+nY/W4aWP3nOFOdf
	 Ry6Sx8nwNwjNhGsf2+qal8PYAWF/rmMs9D5UA5N4Uw/CdigpAXuIYw6xk+OlYPErrh3Je
	 6gADUFknX6CCs2z3nPBz6eXrDSm19TrJOEpKtfksHHMYs/dwvabQg48iDCCAuwWYv72s8
	 tyW/7darGsRDddpq1ZNSOZAqOmVK10+fuP5SyzDW0sVr8Lm8GBS5tozjiTLhONa4vVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jDallYPV;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF4B3606A699
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 10:43:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF4B3606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jDallYPV
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c5a81651150so156016066b.1
        for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 02:43:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798627396; x=1799232196; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=zjMQdUW4Uh3XZk68E3qhVt8wlEpHoXLP0m/HjDLXq7A=;
        b=jDallYPVBRDl+FyylFALsw9+dt5rQ/FQdf13AXaF8xA6P2v5KI1r3CMD95OB7RFTsY
         E4n8kVFbpB086B05DLL+TrVyU+OmHgywsR/yM7RnFxZHd6ljOcNHnOwOEls3W9t63uI8
         Spv8iJo8ojxJKzix/De8Y+E97MeYXmVfaImnWiJnSIR+fbe/LaLIrRn9KrWPAJSvRmT1
         Xbf/Rb5FPmufLSEUMuZK70SozZ2LwNJkOZBAC4H21YCS9jAmxEqQoUPxJpWC8TLUmnBK
         2JB7/FMEINyXxNvVaJYefljmpQO7tSlkkAPw/KE9RFgmeEaBmQ/IVYXZlRH/eoQYMzdN
         YoMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798627396; x=1799232196;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=zjMQdUW4Uh3XZk68E3qhVt8wlEpHoXLP0m/HjDLXq7A=;
        b=1CtpWefdFxl9eazD9nkqKSEVGN2ZLLbpSjWJO/+nRWfgAjqmk1CrqzVYEIOcpygkmw
         OZ/FZLyfSPazT8P8uUs9fHSs66Rym1C/xYP3dJmzuOXQ5lTFCQAhi4TsJ32WOrTN8to9
         wYG4g6i3S+KXhZpajl2GzasINxiIMS2TUmHSqHGrxQhe2P0jUKwSEgMzmNNRxRVUhSte
         GzvitUKxhNVP5N7evyQv36CHiBm6KZT6pP9tA6/FKFQLXyo0IyqNLHvOuafL3vw/zeMf
         gVL9bc1CaTooSekpgMcQ+XzR9fYbNKXXQzXy89SFOuLsmCTcj6px/BeiSs5CP2K1njdV
         jDOQ==
X-Forwarded-Encrypted: i=1; AL+hErGrE9xLfHOye4qVNNzyr3cCvxd0J02y+IeagEkN5jJKGfrgeW2wGQZAbyWzhwsifZCLDTejCErxjgnO@vger.kernel.org
X-Gm-Message-State: AB4q+uHDktSIHi+i3dRuwC5pMxXIGlFPA4nmBv2wzPZ23LIz6KSzaAtv
	gezTMvF18ceEi6spVFdNYN+ctcAUB+JkGm30BMvP5+hVnyQLJ8dJW2Co2SnbpOB6MjnUU9IYVqD
	ujCxXPq4=
X-Gm-Gg: AZFdTZczonIfOnwjcbpA9m3lTdMU31PBLGax1RLpIh+RQQzKkTQb01c9HzkqN/dRVhw
	RB0sRexY9+ExXUIAFEJiY919YAfjJsxqSjDWKmNR8zz5S8RbUIc+pRO7ln5mNkszeUHxR2PxzyA
	IR9+5XQY8V+3iM0f1nXvlPgEOXQscG8QAS8/K8mg75jKuvYrGe9iLvPHIoM7vYvzdjuiCufTGXf
	RjjA0/5BkILGw8+kOv7vDTQ0dko8sZ8Wwql50hszwxANDl4v5a8wvUdEEqI2Ts3Z5skeqgxbnXp
	ydzTb36ZyVlhPD25y13QB6vcsb6+uD/tC8GNJVLcNDRtWRBM/zgDV0iz8OGFdYLdwhMw7V+/nXK
	jgWA+3m5Ob73JD8FC7wPtTeyzE5xffChoRfvN5lHHX5TPUUw7R8kGiQqlNSG1AFezXSgmwgHHDP
	wXH36MWLPvb+7UlNdoJDIhjdqSce5sgMYu1lg8znPiBiJhAEjl40J2g7hYbxr6q+YK+TYlznqen
	mnV2hqBJ0ojGeJUPR7qcf5CzFaGeY1Fk07xqC4ptzThtz9NcYz8CvK7CfQJ7GiPUucRBKVBl8+n
	orQJHkrtOWq8ljxK54jHhvUvKse70x+M1Sp8UK4H1aXpVepwKyzJ98HonTEMsr1ulyTgwy+XRjt
	shVVATaQL6S6eSlw2/5+/sHlYu8xAVOXkwYEYJK5C
X-Received: by 2002:a17:907:940f:b0:c58:f229:4522 with SMTP id a640c23a62f3a-c59ea81d0e7mr1553972866b.35.1798627396431;
        Wed, 30 Dec 2026 02:43:16 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6376ddsm939430466b.55.2026.12.30.02.43.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 02:43:16 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Wed, 30 Dec 2026 10:43:08 +0000
Subject: [PATCH v2 03/15] scsi: ufs: core: mask MCQ IAG interrupt with
 quirk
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261230-blazer-ufs-v2-3-e7a333deffb9@linaro.org>
References: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
In-Reply-To: <20261230-blazer-ufs-v2-0-e7a333deffb9@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>, 
 Stanley Jhu <stanleyjhu@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Philipp Zabel <p.zabel@pengutronix.de>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 google-soc@lists.linux.dev, linux-scsi@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

ufshcd_mcq_make_queues_operational() masks only MCQ_CQ_EVENT_STATUS when
UFSHCD_QUIRK_MCQ_BROKEN_INTR is set, leaving MCQ_IAG_EVENT_STATUS
enabled on the legacy UFSHCI interrupt line.

Commit 98eff361647e ("scsi: ufs: core: Handle MCQ IAG events") added
MCQ_IAG_EVENT_STATUS to UFSHCD_ENABLE_MCQ_INTRS without updating the
UFSHCD_QUIRK_MCQ_BROKEN_INTR mask. Because ufshcd_config_mcq() calls
ufshcd_mcq_make_queues_operational() after vops->config_esi(), hosts
that route completions to dedicated per-queue wired IAG interrupts have
IAGES re-enabled on the main interrupt line, causing duplicate handling
on both lines.

Mask MCQ_IAG_EVENT_STATUS alongside MCQ_CQ_EVENT_STATUS when
UFSHCD_QUIRK_MCQ_BROKEN_INTR is set, and update the quirk comment.

Fixes: 98eff361647e ("scsi: ufs: core: Handle MCQ IAG events")
Reviewed-by: Bart Van Assche <bvanassche@acm.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/ufs/core/ufs-mcq.c | 2 +-
 include/ufs/ufshcd.h       | 5 +++--
 2 files changed, 4 insertions(+), 3 deletions(-)

diff --git a/drivers/ufs/core/ufs-mcq.c b/drivers/ufs/core/ufs-mcq.c
index 2b3de774474b..fe203a948bd2 100644
--- a/drivers/ufs/core/ufs-mcq.c
+++ b/drivers/ufs/core/ufs-mcq.c
@@ -384,7 +384,7 @@ void ufshcd_mcq_make_queues_operational(struct ufs_hba *hba)
 	/* Enable required interrupts */
 	intrs = UFSHCD_ENABLE_MCQ_INTRS;
 	if (hba->quirks & UFSHCD_QUIRK_MCQ_BROKEN_INTR)
-		intrs &= ~MCQ_CQ_EVENT_STATUS;
+		intrs &= ~(MCQ_CQ_EVENT_STATUS | MCQ_IAG_EVENT_STATUS);
 	ufshcd_enable_intr(hba, intrs);
 
 	for (i = 0; i < hba->nr_hw_queues; i++) {
diff --git a/include/ufs/ufshcd.h b/include/ufs/ufshcd.h
index fda437491eaa..c0f99c08e072 100644
--- a/include/ufs/ufshcd.h
+++ b/include/ufs/ufshcd.h
@@ -764,8 +764,9 @@ enum ufshcd_quirks {
 
 	/*
 	 * Some host raises interrupt (per queue) in addition to
-	 * CQES (traditional) when ESI is disabled.
-	 * Enable this quirk will disable CQES and use per queue interrupt.
+	 * CQES/IAGES (traditional) when ESI is disabled.
+	 * Enabling this quirk disables CQES and IAGES and uses per-queue
+	 * interrupts.
 	 */
 	UFSHCD_QUIRK_MCQ_BROKEN_INTR			= 1 << 20,
 

-- 
2.98.0.rc2.307.g244b56dba8-goog

