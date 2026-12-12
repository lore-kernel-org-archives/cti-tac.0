Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.138
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797108777;
	b=r4ihgLDZLFAACuSN1q0zCmQym6nO2gCkfcVPMIduJ0K+eGXE8ESkYKza26xcgDfFRdtN
	 SGZD8yxdOaZt5NVwU7JsoOGWRiRSDQ/VmEznMnLJ2+irTUHJQ629QBW+fS/mO1ZCQoVhZ
	 G1uxZ9ltp3t97ueURj+osd6NyMaXK+jAPxtb9yP/g6a2OZBAM9xdFcOGKKOSB9r36s0CL
	 E1s+J2Je3tFNBOSBO5adQYhfJ68gWbhONrFmYoqA2QXqI2t96dz29I8XqyVNPHYSOIg9Z
	 kuJJ1BMMqMDTjBrpjXhrijzM9V9iMITe6pTcMbWWsaE3gW5UBS7TV7kM5hpQD626x5Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797108777;
	h=Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:X-Mimecast-Spam-Score:X-Mimecast-MFC-PROC-ID:
	 X-Mimecast-Originator:Content-Transfer-Encoding:content-type;
	bh=+1vQozU1CO7ynXNw+4z9E20HBP3YcS2uWTBzodksTeA=;
	b=4UD4HefME0Zsi/XMtKvUfTzkhj9ABzDRY3YGT3zAEwgAyZUGlMUgVtRuej1zQidZps7E
	 RqxIqzy0IwJrIaxd30AYdQ2m3HgjRxgkyIcUTVqogMEmcff3FBk7KO4+e4ZdE6d02tYAL
	 HrYOImDiORgQOQtZ1lLeNP3nRYOq5Ef14O1hYafxwOo+lSHcADHy8QBCu4k9w/CFPznuV
	 dCrNXl3Bra/zbA8pDkMI2S0y4eGwWC58+IOWdsi5U+sX3ripOf873SenYewL5JOxWbaeg
	 E7ZcUz4ROb+a/akhIc5U8dXQ7SzKUbq/rXVAFuAOLk5fi2qvwOf4GgCTtKddX8fQB5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hW1cIFKC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=140.211.166.138
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0672606A31A
	for <cti-tac@lists.linuxfoundation.org>; Sat, 12 Dec 2026 20:52:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hW1cIFKC
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7813481279
	for <cti-tac@lists.linuxfoundation.org>; Sat, 12 Dec 2026 20:52:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
X-Spam-Flag: NO
X-Spam-Score: -2.159
X-Spam-Level:
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id AJxViW4m84k8 for <cti-tac@lists.linuxfoundation.org>;
 Sat, 12 Dec 2026 20:52:55 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org A3A6580EBC
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=170.10.133.124
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797108775;
	b=bIoSnNtOdJ77gt9/mxXmLR4sHau9r3TacA58EYHkWZ5oy9TyrjGTuLwegoBPZavLZKJ4
	 3UwOCHEYYtR4oPNUQXOq43RbCtA2C060xhZAbHq38P5FgcsMMaA8GwROjXEtfL67oQIry
	 0TS6ovsOVByRPCNwK75G1ch+Hf/hORbhpFxveRYk3Jo2PoOW3zTKCOTdT2XTtWKDfi3ZP
	 2aBBaHKhJtdi5eRv4phNpEqduTBTH3vLZ6I3hvbVQa1T6bjnidFuuV6LosuGb3FEWBt7n
	 RnffpHYG/96PGsaVsVtsT7yVND/weOCszzShVIPbkj5y2WF851cVJ73Sc39CiADcf3A==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797108775;
	h=Received-SPF:DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:X-Mimecast-Spam-Score:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type;
	bh=+1vQozU1CO7ynXNw+4z9E20HBP3YcS2uWTBzodksTeA=;
	b=G18tBaPrDCcpYwAUVMh4FQS4tGRE0Bt81YNW07Dp8DYxmQSsTtSIXHlG+/DEK2swvBlq
	 rfnwFmaOS0VdaeDWYFsefO0FW+WqbJ85hxejDoPJayBOXzau2q7bq1TS0qX7ssEYXIdY+
	 hiaj4JuMZHRIMbJKf20WDElxTk/w9pUYmgxMruBMt65K1GtjMe0Jm/TNftQb4CCeiM4/x
	 uA7XXgmsMtGCArl9bxCAzmIUWcllWyeH87eJBta+Cu+LeS1yy3i6LcjvHjbDJcEtQQE3o
	 TK2W0NvbRQWlF/hLbYxYTN9Afc5VqgmqEpp0YgkVhTBBr/+Xmb6ATd82s5skLW6f4iw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hW1cIFKC;
	arc=none smtp.remote-ip=170.10.133.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.133.124; helo=us-smtp-delivery-124.mimecast.com; envelope-from=carlos@redhat.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp1.osuosl.org;
	dkim=pass (1024-bit key, unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=hW1cIFKC
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.133.124])
	by smtp1.osuosl.org (Postfix) with ESMTPS id A3A6580EBC
	for <cti-tac@lists.linuxfoundation.org>; Sat, 12 Dec 2026 20:52:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797108775;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding;
	bh=+1vQozU1CO7ynXNw+4z9E20HBP3YcS2uWTBzodksTeA=;
	b=hW1cIFKCnVfbn2cVjk3DAaxU9OikfH3/JYiNaBpF1WNxL0El7do+Q7uVyo732/EA8Ms/Ia
	eIIuDoooy1OeS9NlP1Xm7exQ1h6NuC0X3wdw6sCcyll3Qzk0LCW8lmFX8f4X2m6mDLsxf6
	8j7Rn/vzD53xNr7nglVvIdGhBESsEVE=
X-MC-Rep: binary re single
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-166-4orUhchgNEybuKuZacKmKg-1; Sat, 12 Dec 2026 20:52:49 +0000
X-MC-Unique: 4orUhchgNEybuKuZacKmKg-1
X-Mimecast-MFC-AGG-ID: 4orUhchgNEybuKuZacKmKg_1797108769
Received: by mail-qv1-f69.google.com with SMTP id 6a1803df08f44-92135a58c91so52182056d6.1
        for <cti-tac@lists.linuxfoundation.org>; Sat, 12 Dec 2026 12:52:49 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797108769; x=1797713569;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+1vQozU1CO7ynXNw+4z9E20HBP3YcS2uWTBzodksTeA=;
        b=EiOGAPO7LQvu7R+sVY99eA8VJdiS0WPk1GqUkxu4nR2c5Tkf4YhYFBXMun6e1g3OiU
         qpHqKavRnyQfrAW7WXPUCl3Qxk806CMyhQKI1wK1lVcGDaSKs2IwAccBx+2cEISDhHCP
         SWlY3G8grP8CgvbQJSVAZYgfKK5+QC3tVbvP9u1xDufDOrCeZ+onBOYX0c9Zz78+SeXX
         /XYo+8XrY0JTIUWxybvxs8TDo7hi/b/JIQIVRdk8Vo8wgZxggecOM2cmSlEYdS3IuqXa
         fZrZipBKAKu7j/pTYwTGzUwC7G7bkk4kbmisBJJ26f+kwVJ0oow20amjo7ySYfqyG72a
         SEhA==
X-Gm-Message-State: AB4q+uHQwJJeY+h20r1ldsIYkXfpii/X2+yqKb/Gug/ajymgPYMZY+3d
	5VxF+NNMlNo9+IwB7wtjNm+1+fGO2240mMQ1Yi2UryV5GJV3hCmikzFMe5ojMgtfeQ0QebIHAyj
	hLk7ZgyyQXjrReQaPzvbuUFQSD2miz8nx8oTkqeXxCdj8zLGvR9XqIkumvAbTSMSof3x+t/fUj5
	/21ig8+a4xRv2ZT6cm/falaxTEdlSS5tR8iYBxT4uU+r6JqeTeHCdAxg==
X-Gm-Gg: AZFdTZeMMXP6yQ9Qj8W0P0kLleNQRxVt6b05hKoX6bzDLaiUth1sfggqKCIEOoLnZOI
	2vvuHKYoSwOuwLUNJerja6fOZ3KJn1vTWFKCumyREavPb0NKXy7uwvuKbkZr3f/IvlmTk9UP9Yt
	qrkk5649lemwsPbbghGv95Qfg8Dsw/tZSK2Uru9bOCgN0EcUCZa925R8xqhUJauL6K+uLILb2ZK
	VmZgu5gSNMCz+JWNLU7UsXt6ckx83g8EbEB+YnEeeBM/vr+/hae8TQP6nqydNrCQGsN2KfnvGm3
	/tPzVcR0co6zwJY/Ji7rJ+2oOUkCyhms0dXYM6Cbz2KMPu6qZzBILPyYsZXNzKzOrnwuFQ3yirT
	I1Fe35NMNxqNXpH3e9UC48Q0T5Dr4jVL6p3SOogpLGNJrMMRfHAaus4hNGDF3ra/IXQFBKJDnd3
	pM2n57ca+hQo3grUw0c4UAo2farY54jKISVrCFQxYPGP+zwn9PtgJtFxvVR/jxnQa92RAOqX2o8
	i5kIA==
X-Received: by 2002:a05:6214:21aa:b0:923:c21c:5b74 with SMTP id 6a1803df08f44-923f5d18101mr40965876d6.7.1797108769252;
        Sat, 12 Dec 2026 12:52:49 -0800 (PST)
X-Received: by 2002:a05:6214:21aa:b0:923:c21c:5b74 with SMTP id 6a1803df08f44-923f5d18101mr40965686d6.7.1797108768851;
        Sat, 12 Dec 2026 12:52:48 -0800 (PST)
Received: from codonell-thinkpadp16vgen1.rmtcaon.csb ([198.48.244.52])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-92405708b65sm1294816d6.3.2026.12.12.12.52.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 12:52:47 -0800 (PST)
From: Carlos O'Donell <carlos@redhat.com>
To: cti-tac@lists.linuxfoundation.org
Cc: Carlos O'Donell <carlos@redhat.com>
Subject: [PATCH 0/1] Adding second key for Carlos O'Donell
Date: Sat, 12 Dec 2026 15:52:22 -0500
Message-ID: <20261212205244.214624-1-carlos@redhat.com>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: cti-tac@lists.linuxfoundation.org
List-Id: <cti-tac.lists.linuxfoundation.org>
List-Post: <mailto:cti-tac@lists.linuxfoundation.org>
List-Help: <mailto:cti-tac+help@lists.linuxfoundation.org>
List-Subscribe: <mailto:cti-tac+subscribe@lists.linuxfoundation.org>
List-Unsubscribe: <mailto:cti-tac+unsubscribe@lists.linuxfoundation.org>
List-Owner: <mailto:cti-tac+owner@lists.linuxfoundation.org>
Precedence: list
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: Wg9tj-1msjqhPghbC6qiWxIDuG2mbtbEsnOgl7bunG0_1797108769
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true

I'm adding a second key to allow me to use my Nitrokey 3 hardware
backed key for committing to the repository.

I've signed the new commit with my previous ssh key, and I'll have
one of the TAC members review this key with me in person at the
next TAC meeting or weekly office hours. Once they confirm I'll
amend the commit to include who verified the key.

Carlos O'Donell (1):
  Add second public key for Carlos O'Donell

 allowed-signers | 1 +
 1 file changed, 1 insertion(+)

-- 
2.56.1


