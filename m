Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=76.223.177.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796899701;
	b=ACDZQAWVegnF/QGET4ELrrE1nDWuddfXSn5XVs4pDMly0bKG693Dv/EOye0I0IrB/4/d
	 ZghRmb2GUL/PGCT/MTcn1319HeUiWfabZUGtQqV0jCAA4KvQSsNziYT1aaJKS8LcWcSB8
	 7/rHl7ykcrRDUEi/WootEmk79u255nx/LGBS5ed/nAIl89Emsutf+UXMQjJeDR5k0eyWq
	 AHkWS7UJ9sTX2EiT18nKPOhj78VWhXAiMrP9Sb5tl7S7+LXHsSpUoB6H9sDORLJYMzENj
	 rXQc8iMMyV23a5S/7w+PMb4m4vQ4uBAN6/vBapVCwC079ta8GJ4uwrSvzd4BXUVIXfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796899701;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:From:To:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:
	 Feedback-ID:X-SES-Outgoing;
	bh=xkBJZjcKHbnLPhipQL1+k7ATVWBPQR2C1WA6TfdN1uU=;
	b=k8hILL18dIvjxdJRtikf+rwtqAAOvxTBImb9bu1aJAWlKcNBY7lfaM+AlgPpGm95+HhO
	 CjG+pvmvNJbC8rrKyvk19V/1WofVwJws8pzQoB+0942OXDOZGcF9el7G6ap7Wz4i7gpxF
	 MOu8UU5pmsbm7G8R1HjCYDgSFteZYpgsbTMaoKQ1QRT3MaKI8OocELQQlifxI1dg0PGFw
	 5gppBcCfwWnTNBHcfpU8z9z5aiomd6eHtwOeMyJO3LVcqSf7DwVfzASrgQ994QVrdaFG/
	 AS95dJs+dleV0Kld8Da2Ugu9V3cKTEMfUlh5yPpgm3CMtIclE19TNwqeDL5kPF77GcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=chinamailserve.com;
	spf=pass smtp.mailfrom=ap-northeast-2.amazonses.com;
	dkim=pass header.d=chinamailserve.com header.i=@chinamailserve.com header.a=rsa-sha256 header.s=n63wckwwhv5j2ou6kbst6kksyd443bf7 header.b=d1mbbJCF;
	dkim=pass header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=fjorytowieawoqs5yj2get7wp7ckelq7 header.b=sDPtin5E;
	arc=none smtp.remote-ip=76.223.177.16
Received: from c177-16.smtp-out.ap-northeast-2.amazonses.com (c177-16.smtp-out.ap-northeast-2.amazonses.com [76.223.177.16])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A25D606A31A
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 10:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A25D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=chinamailserve.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=ap-northeast-2.amazonses.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=chinamailserve.com header.i=@chinamailserve.com header.a=rsa-sha256 header.s=n63wckwwhv5j2ou6kbst6kksyd443bf7 header.b=d1mbbJCF;
	dkim=pass (1024-bit key, unprotected) header.d=amazonses.com header.i=@amazonses.com header.a=rsa-sha256 header.s=fjorytowieawoqs5yj2get7wp7ckelq7 header.b=sDPtin5E
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=n63wckwwhv5j2ou6kbst6kksyd443bf7; d=chinamailserve.com;
	t=1796899700;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date;
	bh=xkBJZjcKHbnLPhipQL1+k7ATVWBPQR2C1WA6TfdN1uU=;
	b=d1mbbJCFCoPmAgKA/On4eMrb8BCSXEyFAscIcs/Lhmia+mm3k9Oea/D/1i34JGhi
	FnHs+6u2JG/acqMBCzOeiGJDfDUJkKbDNzY57uPFzaQ2LE/Xx+nJVWKUdQAI55QGyRO
	7m5y10meSUHQeN8tM2dLiQQ8RnmA6fwniYj+2aUv8cwKo+G8bPGSrSCHdSJGRGRp/TH
	dP8iqNW/B07tfnhq9AwY5JTNguaB7XkJN73t4AseoMEbq5tpoBicSRvMZw/eEIa2O+s
	21ENxfiQHDvt+0P8fU/cueX8Z+C+1KfBJe1eFeg3BaAj+oHBMULYFh2hdm74hWOj1Bh
	hLA6YIySlA==
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/simple;
	s=fjorytowieawoqs5yj2get7wp7ckelq7; d=amazonses.com; t=1796899700;
	h=From:To:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Message-ID:Date:Feedback-ID;
	bh=xkBJZjcKHbnLPhipQL1+k7ATVWBPQR2C1WA6TfdN1uU=;
	b=sDPtin5EnSzoP70fP9VxOs1mLmnCjC1aDPDRWNgKpkn/ugeLnuP+bOVzGiAcZ4De
	UctLV0Y5KIfSS0I0konLL02U5ovyAvYg51v9+DN0MZN3DahcwHZ04gJL6nXB5O8vRy+
	KFr/L8cX/9XfE2Tw2Pr8y+5PcNKlVURQQjxv1VTk=
From: Account Team <account@chinamailserve.com>
To: devicetree@vger.kernel.org
Subject: =?UTF-8?Q?Your_AWS_account_is_scheduled_for_suspension=E2=80=8B=E2=80=8B?=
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
Content-Transfer-Encoding: quoted-printable
Message-ID: <010c01a25f917cdf-f2987d6a-8b2a-4abd-a96e-7c0781f20d4c-000000@ap-northeast-2.amazonses.com>
Date: Thu, 10 Dec 2026 10:48:19 +0000
Feedback-ID: ::1.ap-northeast-2.yYauvnuckIaAa3cWxu12dMU9SQ7F5wn0yPS01W03BRI=:AmazonSES
X-SES-Outgoing: 2026.12.10-76.223.177.16

Hello,

We were unable to charge your AWS account for the current billing period. T=
he account is scheduled for suspension on 20 December 2026.

Sign in to your AWS console to complete the payment and keep your services =
active.

Kind regards,
Account Team

https://us-east-2-account-notice-93c5.s3.us-east-2.amazonaws.com/billing/ac=
count.html
=E2=80=8C=E2=80=8C
